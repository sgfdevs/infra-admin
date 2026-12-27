variable "aws_region" {
  type = string
}

variable "foundation" {
  description = "Deployment role inputs from aws/foundation."
  type = object({
    state_bucket_name                           = string
    state_lock_table_name                       = string
    k3s_oidc_issuer                             = string
    k3s_policy_path                             = string
    k3s_workload_boundary_name                  = string
    k3s_application_s3_workload_boundary_name   = string
    vm_workloads_policy_path                    = string
    vm_workloads_parameter_reader_boundary_name = string
    vm_workloads_parameter_path                 = string
  })
}

variable "ses" {
  description = "Deployment role inputs from aws/ses."
  type = object({
    application_ses_senders = map(object({
      domain      = string
      path        = string
      policy_name = string
    }))
    email_identities = map(string)
  })
}
