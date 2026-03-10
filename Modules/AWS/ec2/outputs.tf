# ----------------------------
# EC2 Outputs
# ----------------------------
output "bastion_instance_id" {
  description = "ID of the bastion EC2 instance"
  value       = aws_instance.bastion.id
}

output "bastion_public_ip" {
  description = "Public IP of the bastion host"
  value       = aws_eip.bastion.public_ip
}

output "bastion_private_ip" {
  description = "Private IP of the bastion host"
  value       = aws_instance.bastion.private_ip
}

output "ec2_security_group_id" {
  description = "Security group ID of EC2 bastion"
  value       = aws_security_group.ec2_sg.id
}