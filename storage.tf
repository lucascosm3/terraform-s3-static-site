# --------------------
# S3 Bucket
# --------------------
resource "aws_s3_bucket" "site" {
  bucket = var.bucket_name

  tags = {
    Project     = "static-site"
    Environment = var.environment
  }
}

# Desabilita o bloqueio de acesso público (necessário para site público)
resource "aws_s3_bucket_public_access_block" "site" {
  bucket = aws_s3_bucket.site.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# Habilita hospedagem de site estático
resource "aws_s3_bucket_website_configuration" "site" {
  bucket = aws_s3_bucket.site.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
}

# Faz upload do index.html
resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.site.id
  key          = "index.html"
  source       = "${path.module}/website/index.html"
  content_type = "text/html"

  # Atualiza automaticamente quando o arquivo mudar
  etag = filemd5("${path.module}/website/index.html")
}

# Faz upload do error.html
resource "aws_s3_object" "error" {
  bucket       = aws_s3_bucket.site.id
  key          = "error.html"
  source       = "${path.module}/website/error.html"
  content_type = "text/html"

  etag = filemd5("${path.module}/website/error.html")
}
