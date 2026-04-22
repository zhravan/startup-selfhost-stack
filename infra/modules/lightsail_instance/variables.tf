variable "name" {
  type        = string
  description = "Lightsail instance name."
}

variable "region" {
  type        = string
  description = "AWS region for Lightsail."
}

variable "availability_zone" {
  type        = string
  description = "Lightsail availability zone (e.g. us-east-1a)."
}

variable "blueprint_id" {
  type        = string
  description = "Lightsail blueprint ID (OS image)."
  default     = "ubuntu_22_04"
}

variable "bundle_id" {
  type        = string
  description = "Lightsail bundle ID (instance size)."
}

variable "ssh_public_key" {
  type        = string
  description = "SSH public key material for instance access."
}

variable "static_ip_name" {
  type        = string
  description = "Static IP resource name."
}

variable "ports" {
  type = list(object({
    protocol = string
    from_port = number
    to_port   = number
    cidrs     = list(string)
  }))
  description = "Public firewall rules for the instance."
  default     = []
}

