include "root" {
  path = find_in_parent_folders()
}

locals {
  env = read_terragrunt_config("${get_terragrunt_dir()}/../env.hcl").locals
}

terraform {
  source = "../../../modules/s3_backup_bucket"
}

inputs = {
  region      = local.env.aws_region
  bucket_name = local.env.backups_bucket_name
}

