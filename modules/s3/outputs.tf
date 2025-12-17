# actual bucket name created by the module
output "bucket_name" {
  value = aws_s3_bucket.this.bucket
}

# final tags attached to the bucket after Terraform computed them (optional for debuggin)
output "tags" {
  value = aws_s3_bucket.this.tags
}
# echoes the kms input
output "kms_key_arn_used" {
  value = var.kms_key_arn
}
