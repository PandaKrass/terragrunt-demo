
# exposes the created key as arn:aws:kms:eu-central-1:123456789012:key/abcd-...
output "key_arn" {
  value = aws_kms_key.this.arn
}
# exposes the alias string as alias/someprefix-dev-s3
output "alias_name" {
  value = aws_kms_alias.this.name
}
