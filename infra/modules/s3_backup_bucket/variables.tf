variable "region" {
  type        = string
  description = "AWS region."
}

variable "bucket_name" {
  type        = string
  description = "S3 bucket name for backups."
}

variable "force_destroy" {
  type        = bool
  description = "Allow Terraform to delete bucket with objects (dangerous)."
  default     = false
}

