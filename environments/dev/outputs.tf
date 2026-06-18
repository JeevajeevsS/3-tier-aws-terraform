output "db_endpoint" {
  value = module.rds.db_endpoint
}

output "db_name" {
  value = module.rds.db_name
}

output "bastion_public_ip" {
  value = module.bastion.bastion_public_ip
}