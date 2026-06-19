# ----------------------------
# Route53 Outputs
# ----------------------------
output "hosted_zone_id" {
  description = "ID of the Route53 hosted zone"
  value       = aws_route53_zone.main.zone_id
}

output "hosted_zone_name" {
  description = "Name of the Route53 hosted zone"
  value       = aws_route53_zone.main.name
}

output "name_servers" {
  description = "Name servers for the hosted zone"
  value       = aws_route53_zone.main.name_servers
}

output "alb_record_fqdn" {
  description = "FQDN of the ALB DNS record"
  value       = aws_route53_record.alb.fqdn
}

output "www_record_fqdn" {
  description = "FQDN of the WWW DNS record"
  value       = aws_route53_record.www.fqdn
}