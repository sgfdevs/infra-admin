variable "aws_region" {
  type = string
}

variable "foundation" {
  description = "Deployment role inputs from aws/foundation."
  type = object({
    vm_workloads_parameter_reader_boundary_arn       = string
    aws_account_id                                   = string
    identity_store_id                                = string
    sgfdevs_k3s_application_s3_workload_boundary_arn = string
    sgfdevs_k3s_oidc_provider_arn                    = string
    sgfdevs_k3s_workload_boundary_arn                = string
    state_bucket_arn                                 = string
    state_bucket_name                                = string
    state_lock_table_arn                             = string
    vm_workloads_parameter_arn                       = string
  })
}

variable "ses" {
  description = "Deployment role inputs from aws/ses."
  type = object({
    application_ses_policy_arns = map(string)
    application_ses_senders = map(object({
      domain      = string
      path        = string
      policy_name = string
    }))
    ses_identity_arns = list(string)
  })
}
