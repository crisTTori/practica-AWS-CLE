# Este output me da la URL de mi web cuando termina el terraform apply
output "url_de_mi_web" {
  description = "Endpoint para acceder al website estatico"
  value       = aws_s3_bucket_website_configuration.mi_web.website_endpoint
}