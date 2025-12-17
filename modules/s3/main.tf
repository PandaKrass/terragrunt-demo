locals {
  bucket_name = "${var.name_prefix}-${var.instance}-${var.service}"

  tags = merge(
    {
      managed_by = "terraform"
      env        = var.env
      component  = "s3"
      service    = var.service
    },
    var.extra_tags
  )
}

# core resource
resource "aws_s3_bucket" "this" {
  bucket = local.bucket_name
  force_destroy = true
  tags   = local.tags
}


# references aws_s3_bucket.this.id so this one will be created later (terrafrom should know)
resource "aws_s3_bucket_versioning" "this" {
  bucket = aws_s3_bucket.this.id

  versioning_configuration {
    status = var.versioning_enabled ? "Enabled" : "Suspended"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "this" {

  bucket = aws_s3_bucket.this.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      # here will be a dependency on kms
      kms_master_key_id = var.kms_key_arn
    }
  }
}
