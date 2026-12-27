include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "aws" {
  path = find_in_parent_folders("aws.hcl")
}

locals {
  offline = contains(["init", "validate", "fmt", "providers"], get_terraform_command())
}

dependency "core" {
  config_path  = "../core"
  skip_outputs = local.offline
}

dependency "ses" {
  config_path  = "../ses"
  skip_outputs = local.offline
}

inputs = {
  core = local.offline ? null : dependency.core.outputs.github_actions_inputs
  ses  = local.offline ? null : dependency.ses.outputs.github_actions_inputs
}
