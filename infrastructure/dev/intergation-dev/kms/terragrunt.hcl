locals {
  # store the contents of the nearest parent terragrunt.hcl inside a local variable, returns an object with inputs
  env_cfg = read_terragrunt_config(find_in_parent_folders("instance.hcl"))
  root_cfg = read_terragrunt_config(find_in_parent_folders("root.hcl"))
}

# using the module located at modules/kms, since we anchor on local.root_cfg.locals.root_dir we don't care about nesting 
terraform {
  source = "${local.root_cfg.locals.root_dir}/../modules/kms"
}

inputs = merge(
  local.env_cfg.inputs,
  {
    key_purpose = "s3"
  }
)
