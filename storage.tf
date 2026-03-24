module "site_bucket" {
  source  = "terraform-aws-modules/s3-bucket/aws"
  version = "~> 4.0"

  bucket = var.bucket_name

  # Site configuration
  website = {
    index_document = "index.html"
    error_document = "error.html"
  }

  # Public access block
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false

  tags = {
    Project     = "static-site"
    Environment = var.environment
  }
}

# Faz upload do index.html
resource "aws_s3_object" "index" {
  bucket       = module.site_bucket.s3_bucket_id
  key          = "index.html"
  source       = "${path.module}/website/index.html"
  content_type = "text/html"

  # Atualiza automaticamente quando o arquivo mudar
  etag = filemd5("${path.module}/website/index.html")
}

# Faz upload do error.html
resource "aws_s3_object" "error" {
  bucket       = module.site_bucket.s3_bucket_id
  key          = "error.html"
  source       = "${path.module}/website/error.html"
  content_type = "text/html"

  etag = filemd5("${path.module}/website/error.html")
}
