output "ses_email_identity_arns" {
  description = "ARNs of the SES identities used for outbound email."
  value       = { for domain, identity in aws_sesv2_email_identity.domain : domain => identity.arn }
}

output "ses_mail_from_domains" {
  description = "Custom MAIL FROM domains used by SES."
  value       = { for domain, attributes in aws_sesv2_email_identity_mail_from_attributes.domain : domain => attributes.mail_from_domain }
}

output "github_actions_inputs" {
  description = "Identifiers used by the GitHub Actions deployment roles."
  value = {
    application_ses_policy_arns = local.application_ses_policy_arns
    application_ses_senders     = { for key, sender in var.ses.application_ses_senders : key => sender }
    ses_identity_arns           = [for identity in aws_sesv2_email_identity.domain : identity.arn]
  }
}
