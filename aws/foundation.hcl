locals {
  state = read_terragrunt_config(find_in_parent_folders("aws.hcl")).locals
}

inputs = {
  foundation = {
    state_bucket_name                           = local.state.state_bucket_name
    state_lock_table_name                       = local.state.state_lock_table_name
    k3s_oidc_issuer                             = "k8s-oidc.sgf.dev"
    k3s_policy_path                             = "/sgfdevs-k3s/"
    k3s_workload_boundary_name                  = "SGFDevsK3sKubernetesWorkloadBoundary"
    k3s_application_s3_workload_boundary_name   = "SGFDevsK3sApplicationS3WorkloadBoundary"
    vm_workloads_policy_path                    = "/vm-workloads/sgfdevs/"
    vm_workloads_parameter_reader_boundary_name = "VMWorkloadsParameterReaderBoundary"
    vm_workloads_parameter_path                 = "/vm-workloads/sgfdevs/infra-vm-workloads"
  }
}
