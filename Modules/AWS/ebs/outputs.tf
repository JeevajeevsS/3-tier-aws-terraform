# ----------------------------
# EBS Outputs
# ----------------------------
output "ebs_volume_id" {
  description = "ID of the EBS volume"
  value       = aws_ebs_volume.main.id
}

output "ebs_volume_arn" {
  description = "ARN of the EBS volume"
  value       = aws_ebs_volume.main.arn
}

output "ebs_volume_size" {
  description = "Size of the EBS volume in GB"
  value       = aws_ebs_volume.main.size
}

output "ebs_volume_type" {
  description = "Type of the EBS volume"
  value       = aws_ebs_volume.main.type
}