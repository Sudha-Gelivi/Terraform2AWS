###########Provider Module##############
module "provider_module" {
source = "./provider_module"
}

###########ec2 Module##############
module "ec2_module" {
  source = "./ec2_module"

  ami_id        = var.ami_id
  instance_type = var.instance_type
}