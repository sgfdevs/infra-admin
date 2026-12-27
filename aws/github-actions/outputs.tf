output "github_actions_app_config_role_arn" {
  description = "IAM role ARN for infra-app-config GitHub Actions."
  value       = module.github_actions.app_config_role_arn
  sensitive   = true
}

output "github_actions_dns_role_arn" {
  description = "IAM role ARN for infra-dns GitHub Actions."
  value       = module.github_actions.dns_role_arn
  sensitive   = true
}

output "github_actions_gh_role_arn" {
  description = "IAM role ARN for infra-gh GitHub Actions."
  value       = module.github_actions.gh_role_arn
  sensitive   = true
}

output "github_actions_vm_workloads_role_arn" {
  description = "IAM role ARN for infra-vm-workloads GitHub Actions."
  value       = module.github_actions.vm_workloads_role_arn
  sensitive   = true
}
