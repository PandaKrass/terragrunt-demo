locals {
  env_cfg  = read_terragrunt_config(find_in_parent_folders("instance.hcl"))
  root_cfg = read_terragrunt_config(find_in_parent_folders("root.hcl"))
  service_name = basename(get_terragrunt_dir())
}

dependency "kms" {
  # dev/<instance>/s3/logs -> ../../kms
  config_path = "../../kms"

  mock_outputs = {
    key_arn = "arn:aws:kms:eu-central-1:111111111111:key/mock-for-plan"
  }

  mock_outputs_allowed_terraform_commands = ["plan", "validate"]
}

terraform {
  source = "${local.root_cfg.locals.root_dir}/../modules/s3"
}

inputs = merge(
  local.env_cfg.inputs,
  {
    service            = local.service_name
    versioning_enabled = false

    kms_key_arn = dependency.kms.outputs.key_arn

    extra_tags = merge(
      local.env_cfg.inputs.extra_tags,
      { purpose = "logs" }
    )
  }
)
