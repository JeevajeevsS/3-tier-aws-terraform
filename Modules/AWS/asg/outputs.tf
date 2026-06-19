# ----------------------------
# ASG Outputs
# ----------------------------
output "asg_id" {
  description = "ID of the Auto Scaling Group"
  value       = aws_autoscaling_group.main.id
}

output "asg_name" {
  description = "Name of the Auto Scaling Group"
  value       = aws_autoscaling_group.main.name
}

output "asg_arn" {
  description = "ARN of the Auto Scaling Group"
  value       = aws_autoscaling_group.main.arn
}

# ----------------------------
# Launch Template Outputs
# ----------------------------
output "launch_template_id" {
  description = "ID of the Launch Template"
  value       = aws_launch_template.main.id
}

output "launch_template_name" {
  description = "Name of the Launch Template"
  value       = aws_launch_template.main.name
}

# ----------------------------
# Security Group Outputs
# ----------------------------
output "asg_security_group_id" {
  description = "Security Group ID of ASG instances"
  value       = aws_security_group.asg_sg.id
}