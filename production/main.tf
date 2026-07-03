module "network" {

  source = "./modules/network"

  project_name = var.project_name

  environment = var.environment

  vpc_cidr = var.vpc_cidr

  public_subnet_cidr = var.public_subnet_cidr

  availability_zone = var.availability_zone
}

module "security" {
  source = "./modules/security"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.network.vpc_id
}

module "iam" {

  source = "./modules/iam"

  project_name = var.project_name

  environment = var.environment

}

module "compute" {

  source = "./modules/compute"

  project_name = var.project_name
  environment  = var.environment

  instance_type = var.instance_type
  key_pair_name = var.key_pair_name

  subnet_id = module.network.public_subnet_id

  security_group_id = module.security.security_group_id

  instance_profile_name = module.iam.instance_profile_name
}

module "eip" {

  source = "./modules/eip"

  project_name = var.project_name
  environment  = var.environment

  instance_id = module.compute.instance_id
}

module "storage" {

  source = "./modules/storage"

  project_name = var.project_name
  environment  = var.environment

  availability_zone = module.compute.availability_zone

  instance_id = module.compute.instance_id
}