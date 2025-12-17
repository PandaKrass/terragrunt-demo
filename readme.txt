root.hcl → global defaults + remote_state + provider

dev/env.hcl → dev-wide inputs (env name, lifecycle tag, etc.)

dev/<instance>/instance.hcl → instance-wide inputs

dev/logs-stack.hcl, dev/kms-stack.hcl, etc. → shared stack logic (per component type)

dev/<instance>/s3/logs/terragrunt.hcl → include "logs_stack" { ... }