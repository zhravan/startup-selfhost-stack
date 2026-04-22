# Copy to env.hcl and edit.

locals {
  # AWS
  aws_region           = "us-east-1"
  availability_zone    = "us-east-1a"

  # Lightsail
  instance_name        = "startup-tools-prod"
  static_ip_name       = "startup-tools-prod-ip"

  # Bundle examples:
  # - nano_3_0   (not enough)
  # - micro_3_0  (tight for Plane)
  # - small_3_0  (recommended starting point)
  bundle_id            = "small_3_0"
  blueprint_id         = "ubuntu_22_04"

  # SSH access
  ssh_public_key_path  = "~/.ssh/id_ed25519.pub"

  # DNS
  route53_zone_id      = "Z1234567890ABCDE" # Route53 hosted zone ID
  domain               = "example.com"

  # Subdomains
  plane_subdomain       = "plane"
  kuma_subdomain        = "kuma"
  paste_subdomain       = "paste"

  # Backups
  backups_bucket_name  = "startup-tools-prod-backups-CHANGE-ME"
  backups_prefix       = "prod"
  backup_iam_user_name = "startup-tools-prod-restic"
}

