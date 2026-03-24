# Policy pública de leitura
resource "aws_s3_bucket_policy" "site" {
  bucket = aws_s3_bucket.site.id

  # Garante que o public access block seja aplicado antes da policy
  depends_on = [aws_s3_bucket_public_access_block.site]

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.site.arn}/*"
      }
    ]
  })
}
