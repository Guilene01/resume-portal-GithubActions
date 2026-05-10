output "frontend_bucket" {
  value = aws_s3_bucket.frontend.bucket
}

output "frontend_website_endpoint" {
  value = aws_s3_bucket_website_configuration.frontend.website_endpoint
}

output "resumes_bucket" {
  value = aws_s3_bucket.resumes.bucket
}

output "alb_dns_name" {
  value = aws_lb.app.dns_name
}

output "api_url" {
  value = "http://${var.api_domain}"
}

output "rds_endpoint" {
  value = aws_db_instance.main.address
}

output "secret_name" {
  value = aws_secretsmanager_secret.db.name
}