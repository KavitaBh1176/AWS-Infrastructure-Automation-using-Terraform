module "network" {
  source = "./modules/network"

  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  availability_zone   = var.availability_zone
}

module "security" {
  source = "./modules/security"

  vpc_id            = module.network.vpc_id
  ssh_ingress_cidr  = var.ssh_ingress_cidr
  http_ingress_cidr = var.http_ingress_cidr
}

module "compute" {
  source = "./modules/compute"

  ami_id             = var.ami_id
  instance_type      = var.instance_type
  subnet_id          = module.network.public_subnet_id
  security_group_ids = [module.security.security_group_id]
  key_name           = var.key_name
  public_key_path    = var.public_key_path
  user_data          = file("${path.module}/userdata.sh")
}
