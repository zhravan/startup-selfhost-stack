provider "aws" {
  region = var.region
}

locals {
  prefix = var.prefix == "" ? "" : "${trim(var.prefix, "/")}/"
}

resource "aws_iam_user" "this" {
  name = var.name
}

data "aws_iam_policy_document" "this" {
  statement {
    sid    = "ListBucket"
    effect = "Allow"
    actions = [
      "s3:ListBucket",
      "s3:GetBucketLocation"
    ]
    resources = [var.bucket_arn]
    condition {
      test     = "StringLike"
      variable = "s3:prefix"
      values   = ["${local.prefix}*"]
    }
  }

  statement {
    sid    = "ObjectRW"
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:DeleteObject",
      "s3:AbortMultipartUpload",
      "s3:ListMultipartUploadParts"
    ]
    resources = ["${var.bucket_arn}/${local.prefix}*"]
  }
}

resource "aws_iam_user_policy" "this" {
  name   = "${var.name}-s3-backup"
  user   = aws_iam_user.this.name
  policy = data.aws_iam_policy_document.this.json
}

