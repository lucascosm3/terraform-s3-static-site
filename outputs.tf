output "website_url" {
  description = "URL pública do site estático"
  value       = "http://${module.site_bucket.s3_bucket_website_endpoint}"
}

output "bucket_name" {
  description = "Nome do bucket criado"
  value       = module.site_bucket.s3_bucket_id
}

output "bucket_arn" {
  description = "ARN do bucket (útil para dar permissões depois)"
  value       = module.site_bucket.s3_bucket_arn
}
