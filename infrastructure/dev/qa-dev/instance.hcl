locals {
  env_cfg       = read_terragrunt_config(find_in_parent_folders("env.hcl"))
  instance_name = basename(get_terragrunt_dir())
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
