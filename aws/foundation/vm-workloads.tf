locals {
  vm_workloads_parameter_arn = "arn:aws:ssm:${var.aws_region}:${data.aws_caller_identity.current.account_id}:parameter${var.foundation.vm_workloads_parameter_path}/*"
}

resource "aws_iam_policy" "vm_workloads_parameter_reader_boundary" {
  name        = var.foundation.vm_workloads_parameter_reader_boundary_name
  path        = var.foundation.vm_workloads_policy_path
  description = "Limit repository-owned parameter readers to the VM workload parameter prefix"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid      = "ReadRepositoryParameters"
        Effect   = "Allow"
        Action   = "ssm:GetParameter"
        Resource = local.vm_workloads_parameter_arn
      },
    ]
  })
}
