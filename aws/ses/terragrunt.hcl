include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "aws" {
  path = find_in_parent_folders("aws.hcl")
}

include "ses" {
  path = find_in_parent_folders("ses.hcl")
}
