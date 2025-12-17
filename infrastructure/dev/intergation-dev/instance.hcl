locals {
  env_cfg       = read_terragrunt_config(find_in_parent_folders("env.hcl"))
  instance_name = "intergation-dev"
}

inputs = merge(
  local.env_cfg.inputs,
  {
    instance = local.instance_name

    extra_tags = merge(
      local.env_cfg.inputs.extra_tags,
      { instance = local.instance_name }
    )
  }
)
