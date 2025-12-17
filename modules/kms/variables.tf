# used when a moduled called from live/

variable "region" {
  type    = string
  default = "eu-west-2"
}

variable "name_prefix" {
  type = string
}

variable "env" {
  type = string
}

variable "key_purpose" {
  type    = string
  default = "s3"
}

variable "extra_tags" {
  type    = map(string)
  default = {}
}

variable "instance" {
  description = "Instance name (qa-dev, hub-dev)"
  type        = string
}