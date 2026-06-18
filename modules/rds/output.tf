output "db_endpoint" {
  description = "RDS endpoint"
  value       = aws_db_instance.mysql.endpoint
}

output "db_name" {
  description = "RDS database identifier"
  value       = aws_db_instance.mysql.identifier
}