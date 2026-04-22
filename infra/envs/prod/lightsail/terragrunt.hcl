include "root" {
  path = find_in_parent_folders()
}

locals {
  env = read_terragrunt_config("${get_terragrunt_dir()}/../env.hcl").locals
}

terraform {
  source = "../../../modules/lightsail_instance"
}

inputs = {
  name              = local.env.instance_name
  region            = local.env.aws_region
  availability_zone = local.env.availability_zone
  blueprint_id      = local.env.blueprint_id
  bundle_id         = local.env.bundle_id
  static_ip_name    = local.env.static_ip_name

  ssh_public_key = file(pathexpand(local.env.ssh_public_key_path))

  # Recommended: keep SSH restricted to your office/VPN egress CIDRs.
  # For initial bootstrap you may temporarily use 0.0.0.0/0 then lock it down.
  ports = [
    {
      protocol  = "tcp"
      from_port = 22
      to_port   = 22
      cidrs     = ["0.0.0.0/0"]
    },
    {
      protocol  = "tcp"
      from_port = 80
      to_port   = 80
      cidrs     = ["0.0.0.0/0"]
    },
    {
      protocol  = "tcp"
      from_port = 443
      to_port   = 443
      cidrs     = ["0.0.0.0/0"]
    }
  ]
}

