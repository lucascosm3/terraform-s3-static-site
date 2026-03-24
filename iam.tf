# Policy pública de leitura
resource "aws_s3_bucket_policy" "site" {
  bucket = module.site_bucket.s3_bucket_id

  # Garante que o public access block seja aplicado antes da policy
  depends_on = [module.site_bucket]

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${module.site_bucket.s3_bucket_arn}/*"
      }
    ]
  })
}
