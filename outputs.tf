output "website_url" {
  description = "URL pública do site estático"
  value       = "http://${aws_s3_bucket_website_configuration.site.website_endpoint}"
}

output "bucket_name" {
  description = "Nome do bucket criado"
  value       = aws_s3_bucket.site.id
}

output "bucket_arn" {
  description = "ARN do bucket (útil para dar permissões depois)"
  value       = aws_s3_bucket.site.arn
}
