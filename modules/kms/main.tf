locals {
  key_name = "${var.name_prefix}-${var.instance}-${var.key_purpose}"

  tags = merge(
    {
      managed_by = "terraform"
      env        = var.env
      component  = "kms"
      purpose    = var.key_purpose
      name       = local.key_name
    },
    var.extra_tags
  )
}

# actual key
resource "aws_kms_key" "this" {
  description             = "KMS key for ${local.key_name}"
  deletion_window_in_days = 7 # that's minimum
  enable_key_rotation     = true

  tags = local.tags
}

# creates an alias for the key instead of referencing the key by id
resource "aws_kms_alias" "this" {
  name          = "alias/${local.key_name}"
  target_key_id = aws_kms_key.this.key_id
}
