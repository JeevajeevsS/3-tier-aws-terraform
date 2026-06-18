terraform {
  required_version = ">= 1.7.0"
}

module "rds" {
  source = "../../modules/rds"

  private_subnet_ids = module.vpc.private_subnet_ids
  db_sg_id           = module.security.db_sg_id
}

module "bastion" {
  source = "../../modules/bastion"

  public_subnet_id = module.vpc.public_subnet_ids[0]
  bastion_sg_id    = module.security.bastion_sg_id
  key_name         = var.key_name
}