#  find_in_parent_folders("root.hcl") searches upward until it finds root.hcl and stores it as local.root_cfg and now can access local.root_cfg.inputs and local.root_cfg.locals.root_dir
locals {
  root_cfg = read_terragrunt_config(find_in_parent_folders("root.hcl"))
  env_name = basename(get_terragrunt_dir())
}

# takes root inputs, then overrides dev-specific values
inputs = merge(
  local.root_cfg.inputs,
  {
    env = local.env_name

    extra_tags = merge(
      local.root_cfg.inputs.extra_tags,
      { lifecycle = "short-lived" }
    )
  }
)