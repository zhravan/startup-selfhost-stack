output "user_name" {
  value = aws_iam_user.this.name
}

output "policy_name" {
  value = aws_iam_user_policy.this.name
}

