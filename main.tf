terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  required_version = ">= 1.3.0"
}

provider "aws" {
  region = var.aws_region
}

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
