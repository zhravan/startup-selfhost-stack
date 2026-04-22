include "root" {
  path = find_in_parent_folders()
}

locals {
  env = read_terragrunt_config("${get_terragrunt_dir()}/../env.hcl").locals
}

dependency "backups" {
  config_path = "../backups"
}

terraform {
  source = "../../../modules/iam_backup_user"
}

inputs = {
  region     = local.env.aws_region
  name       = local.env.backup_iam_user_name
  bucket_arn = dependency.backups.outputs.bucket_arn
  prefix     = local.env.backups_prefix
}

