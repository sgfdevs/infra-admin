variable "aws_profile" {
  type    = string
  default = null
}

provider "aws" {
  profile = var.aws_profile
  region  = var.aws_region
}
