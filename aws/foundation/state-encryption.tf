resource "aws_kms_key" "opentofu" {
  for_each = toset(["infra-admin", "infra-environments"])

  description             = "OpenTofu state and plans for sgfdevs/${each.key}"
  enable_key_rotation     = true
  deletion_window_in_days = 30

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "EnableAccountIAMPolicies"
        Effect    = "Allow"
        Principal = { AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root" }
        Action    = "kms:*"
        Resource  = "*"
      },
      {
        Sid       = "RequireRepositoryContext"
        Effect    = "Deny"
        Principal = "*"
        Action    = ["kms:GenerateDataKey*", "kms:Decrypt"]
        Resource  = "*"
        Condition = {
          StringNotEquals = {
            "kms:EncryptionContext:Repository" = "sgfdevs/${each.key}"
          }
        }
      }
    ]
  })

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_kms_alias" "opentofu" {
  for_each = aws_kms_key.opentofu

  name          = "alias/${each.key}-state"
  target_key_id = each.value.key_id
}

output "opentofu_kms_key_arns" {
  description = "KMS key ARNs by infrastructure repository."
  value       = { for repository, key in aws_kms_key.opentofu : repository => key.arn }
}
