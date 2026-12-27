output "backend_bucket_name" {
  description = "S3 bucket name for OpenTofu state storage."
  value       = aws_s3_bucket.tfstate_state.bucket
}

output "backend_table_name" {
  description = "DynamoDB table name for state locking."
  value       = aws_dynamodb_table.tflock_state.name
}

output "sgfdevs_k3s_application_s3_workload_boundary_arn" {
  description = "Permissions boundary ARN for application-managed Kubernetes S3 workload roles."
  value       = aws_iam_policy.sgfdevs_k3s_application_s3_workload_boundary.arn
}

output "sgfdevs_k3s_oidc_provider_arn" {
  description = "IAM OIDC provider ARN for the SGF Devs K3s cluster."
  value       = aws_iam_openid_connect_provider.sgfdevs_k3s.arn
}

output "sgfdevs_k3s_workload_boundary_arn" {
  description = "Permissions boundary ARN for SGF Devs K3s Kubernetes workload roles."
  value       = aws_iam_policy.sgfdevs_k3s_kubernetes_workload_boundary.arn
}

output "github_actions_inputs" {
  description = "Identifiers used by the GitHub Actions deployment roles."
  value = {
    vm_workloads_parameter_reader_boundary_arn       = aws_iam_policy.vm_workloads_parameter_reader_boundary.arn
    aws_account_id                                   = data.aws_caller_identity.current.account_id
    identity_store_id                                = local.identity_store_id
    sgfdevs_k3s_application_s3_workload_boundary_arn = aws_iam_policy.sgfdevs_k3s_application_s3_workload_boundary.arn
    sgfdevs_k3s_oidc_provider_arn                    = aws_iam_openid_connect_provider.sgfdevs_k3s.arn
    sgfdevs_k3s_workload_boundary_arn                = aws_iam_policy.sgfdevs_k3s_kubernetes_workload_boundary.arn
    state_bucket_arn                                 = aws_s3_bucket.tfstate_state.arn
    state_bucket_name                                = aws_s3_bucket.tfstate_state.bucket
    state_lock_table_arn                             = aws_dynamodb_table.tflock_state.arn
    vm_workloads_parameter_arn                       = "arn:aws:ssm:${var.aws_region}:${data.aws_caller_identity.current.account_id}:parameter/vm-workloads/sgfdevs/infra-vm-workloads/*"
  }
}
