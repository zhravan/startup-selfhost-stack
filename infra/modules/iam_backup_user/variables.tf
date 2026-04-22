variable "region" {
  type        = string
  description = "AWS region."
}

variable "name" {
  type        = string
  description = "IAM user name."
}

variable "bucket_arn" {
  type        = string
  description = "Backup bucket ARN."
}

variable "prefix" {
  type        = string
  description = "Optional key prefix restriction within the bucket."
  default     = ""
}

