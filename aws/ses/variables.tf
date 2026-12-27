variable "aws_region" {
  type = string
}

variable "ses" {
  type = object({
    application_ses_senders = map(object({
      domain      = string
      path        = string
      policy_name = string
    }))
    email_identities = map(string)
  })
}
