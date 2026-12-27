include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "aws" {
  path = find_in_parent_folders("aws.hcl")
}

locals {
  offline = contains(["init", "validate", "fmt", "providers"], get_terraform_command())
}

dependency "foundation" {
  config_path  = "../foundation"
  skip_outputs = local.offline
}

dependency "ses" {
  config_path  = "../ses"
  skip_outputs = local.offline
}

inputs = {
  foundation = local.offline ? null : dependency.foundation.outputs.github_actions_inputs
  ses        = local.offline ? null : dependency.ses.outputs.github_actions_inputs
}
