variable "region" {
  type        = string
  description = "AWS region."
}

variable "zone_id" {
  type        = string
  description = "Route53 hosted zone id."
}

variable "records" {
  type = map(object({
    name = string
    type = string
    ttl  = number
    values = list(string)
  }))
  description = "DNS records to create."
}

