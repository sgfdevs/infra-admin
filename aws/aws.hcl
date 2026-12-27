locals {
  state_bucket_name     = "sgfdevs-infra-tf-state"
  state_lock_table_name = "sgfdevs-infra-tflock"
}

inputs = {
  aws_region = "us-east-2"
}
