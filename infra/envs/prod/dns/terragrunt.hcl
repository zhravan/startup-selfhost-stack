include "root" {
  path = find_in_parent_folders()
}

locals {
  env = read_terragrunt_config("${get_terragrunt_dir()}/../env.hcl").locals
}

dependency "lightsail" {
  config_path = "../lightsail"
}

terraform {
  source = "../../../modules/route53_records"
}

inputs = {
  region  = local.env.aws_region
  zone_id = local.env.route53_zone_id
  records = {
    plane = {
      name   = "${local.env.plane_subdomain}.${local.env.domain}"
      type   = "A"
      ttl    = 60
      values = [dependency.lightsail.outputs.public_ip]
    }
    kuma = {
      name   = "${local.env.kuma_subdomain}.${local.env.domain}"
      type   = "A"
      ttl    = 60
      values = [dependency.lightsail.outputs.public_ip]
    }
    paste = {
      name   = "${local.env.paste_subdomain}.${local.env.domain}"
      type   = "A"
      ttl    = 60
      values = [dependency.lightsail.outputs.public_ip]
    }
  }
}

