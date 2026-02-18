module "vpc" {
  source = "./modules/vpc"
  name   = local.name_prefix
}

module "ec2" {
  source        = "./modules/ec2"
  name          = local.name_prefix
  instance_type = var.instance_type
}
