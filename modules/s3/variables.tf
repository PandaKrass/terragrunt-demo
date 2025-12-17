variable "region" {
  type    = string
  default = "eu-central-1"
}

variable "name_prefix" {
  type = string
}

variable "env" {
  type = string
}

variable "service" {
  type = string
}

variable "versioning_enabled" {
  type    = bool
  default = true
}

#  dependency input
variable "kms_key_arn" {
  type = string
}

variable "extra_tags" {
  type    = map(string)
  default = {}
}

variable "instance" {
  description = "Instance name (hub-dev)"
  type        = string
}