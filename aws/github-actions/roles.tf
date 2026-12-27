module "github_actions" {
  source = "./modules/github-actions"

  vm_workloads_parameter_reader_boundary_arn = var.foundation.vm_workloads_parameter_reader_boundary_arn

  application_ses_policy_arns                      = var.ses.application_ses_policy_arns
  application_ses_senders                          = var.ses.application_ses_senders
  aws_account_id                                   = var.foundation.aws_account_id
  identity_store_id                                = var.foundation.identity_store_id
  oidc_provider_arn                                = aws_iam_openid_connect_provider.github_actions.arn
  ses_identity_arns                                = var.ses.ses_identity_arns
  sgfdevs_k3s_application_s3_workload_boundary_arn = var.foundation.sgfdevs_k3s_application_s3_workload_boundary_arn
  sgfdevs_k3s_oidc_provider_arn                    = var.foundation.sgfdevs_k3s_oidc_provider_arn
  sgfdevs_k3s_workload_boundary_arn                = var.foundation.sgfdevs_k3s_workload_boundary_arn
  state_bucket_arn                                 = var.foundation.state_bucket_arn
  state_bucket_name                                = var.foundation.state_bucket_name
  state_lock_table_arn                             = var.foundation.state_lock_table_arn
  vm_workloads_parameter_arn                       = var.foundation.vm_workloads_parameter_arn
}
