locals {
  env = terraform.workspace
  name_prefix = "app-${local.env}"
}
