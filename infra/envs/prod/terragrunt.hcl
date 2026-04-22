locals {
  env = read_terragrunt_config("${get_terragrunt_dir()}/env.hcl").locals
}

generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
provider "aws" {
  region = "${local.env.aws_region}"
}
EOF
}

remote_state {
  backend = "local"
  config = {
    path = "${get_terragrunt_dir()}/.terraform-state/terraform.tfstate"
  }
}

