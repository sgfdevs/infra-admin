data "aws_caller_identity" "current" {}

locals {
  application_ses_senders = {
    methodconf = {
      domain      = "methodconf.com"
      path        = "methodconf"
      policy_name = "MethodConfSESSender"
    }
    sgf_dev = {
      domain      = "sgf.dev"
      path        = "sgf-dev"
      policy_name = "SgfDevSESSender"
    }
  }
  application_ses_policy_arns = {
    for key, application in local.application_ses_senders :
    key => "arn:aws:iam::${data.aws_caller_identity.current.account_id}:policy/applications/${application.path}/${application.policy_name}"
  }
}

resource "aws_iam_policy" "application_ses_sender" {
  for_each = local.application_ses_senders

  name        = each.value.policy_name
  path        = "/applications/${each.value.path}/"
  description = "Allow ${each.value.domain} applications to send email from their tagged address"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ses:SendEmail",
          "ses:SendRawEmail"
        ]
        Resource = [
          aws_sesv2_email_identity.domain[each.value.domain].arn,
          aws_sesv2_configuration_set.transactional.arn,
          "arn:aws:ses:${var.aws_region}:${data.aws_caller_identity.current.account_id}:configuration-set/application-${each.value.path}-*",
        ]
        Condition = {
          StringEquals = {
            "ses:FromAddress" = "$${aws:PrincipalTag/SESFromAddress}"
          }
        }
      }
    ]
  })
}
