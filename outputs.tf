output "alb_dns_endpoint" {
  value       = "http://${aws_lb.main.dns_name}"
  description = "The public-facing URL of your deployed production stack"
}