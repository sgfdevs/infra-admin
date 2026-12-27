data "aws_caller_identity" "current" {}

data "aws_ssoadmin_instances" "current" {}

locals {
  account_id = data.aws_caller_identity.current.account_id
}

module "github_actions" {
  source = "./modules/github-actions"

  workload_paths = var.foundation

  aws_account_id    = local.account_id
  identity_store_id = one(data.aws_ssoadmin_instances.current.identity_store_ids)
  oidc_provider_arn = aws_iam_openid_connect_provider.github_actions.arn

  application_ses_senders = var.ses.application_ses_senders
  application_ses_policy_arns = {
    for key, application in var.ses.application_ses_senders :
    key => "arn:aws:iam::${local.account_id}:policy/applications/${application.path}/${application.policy_name}"
  }
  ses_identity_arns = [
    for domain in sort(values(var.ses.email_identities)) : "arn:aws:ses:${var.aws_region}:${local.account_id}:identity/${domain}"
  ]

  sgfdevs_k3s_application_s3_workload_boundary_arn = "arn:aws:iam::${local.account_id}:policy${var.foundation.k3s_policy_path}${var.foundation.k3s_application_s3_workload_boundary_name}"
  sgfdevs_k3s_oidc_provider_arn                    = "arn:aws:iam::${local.account_id}:oidc-provider/${var.foundation.k3s_oidc_issuer}"
  sgfdevs_k3s_workload_boundary_arn                = "arn:aws:iam::${local.account_id}:policy${var.foundation.k3s_policy_path}${var.foundation.k3s_workload_boundary_name}"
  vm_workloads_parameter_reader_boundary_arn       = "arn:aws:iam::${local.account_id}:policy${var.foundation.vm_workloads_policy_path}${var.foundation.vm_workloads_parameter_reader_boundary_name}"

  state_bucket_name    = var.foundation.state_bucket_name
  state_bucket_arn     = "arn:aws:s3:::${var.foundation.state_bucket_name}"
  state_lock_table_arn = "arn:aws:dynamodb:${var.aws_region}:${local.account_id}:table/${var.foundation.state_lock_table_name}"
}
