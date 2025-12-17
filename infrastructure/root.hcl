# path anchor, get_terragrunt_dir() returns the folder where root.hcl lives so child files can reference modules like this: "${local.root_cfg.locals.root_dir}/../modules/kms"
locals {
  root_dir = get_terragrunt_dir()
}


# without root would have to repeat these in every stack:
inputs = {
  env = "prod"
  name_prefix = "sre"
  extra_tags = {
    project = "kms-s3-deps-demo"
  }
}

generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite"
  contents  = <<EOF
terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}
EOF
}