# Creo el bucket donde voy a guardar mi web
resource "aws_s3_bucket" "mi_web" {
  bucket = var.bucket_name
}

# S3 por defecto bloquea el acceso publico, lo desactivo porque mi web tiene que ser publica
resource "aws_s3_bucket_public_access_block" "mi_web" {
  bucket = aws_s3_bucket.mi_web.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# Le digo a S3 que este bucket va a funcionar como un sitio web
resource "aws_s3_bucket_website_configuration" "mi_web" {
  bucket = aws_s3_bucket.mi_web.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
}

# Politica para que cualquiera pueda leer los archivos del bucket
resource "aws_s3_bucket_policy" "mi_web" {
  bucket = aws_s3_bucket.mi_web.id

  depends_on = [aws_s3_bucket_public_access_block.mi_web]

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.mi_web.arn}/*"
      }
    ]
  })
}

# Subo el archivo index.html al bucket
resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.mi_web.id
  key          = "index.html"
  source       = "web/index.html"
  content_type = "text/html"
}

# Subo el archivo error.html al bucket
resource "aws_s3_object" "error" {
  bucket       = aws_s3_bucket.mi_web.id
  key          = "error.html"
  source       = "web/error.html"
  content_type = "text/html"
}