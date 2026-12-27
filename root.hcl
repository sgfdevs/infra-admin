terraform_binary = "tofu"

locals {
  state_keys = {
    "aws/foundation"     = "global/infra.tfstate"
    "aws/github-actions" = "admin/aws/github-actions/terraform.tfstate"
    "aws/ses"            = "admin/aws/ses/terraform.tfstate"
    "gcp/method-conf"    = "sgfdevs/infra-gcp-core/terraform.tfstate"
    "github"             = "sgfdevs/infra-gh/terraform.tfstate"
  }
}

remote_state {
  backend = "s3"

  config = {
    bucket         = "sgfdevs-infra-tf-state"
    key            = local.state_keys[path_relative_to_include()]
    region         = "us-east-2"
    dynamodb_table = "sgfdevs-infra-tflock"
    encrypt        = true
    use_lockfile   = true
  }
}

exclude {
  if      = true
  actions = ["apply", "destroy"]
  no_run  = true
}
