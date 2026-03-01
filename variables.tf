variable "region" {
  description = "Region de AWS donde voy a desplegar"
  type        = string
  default     = "eu-west-1"
}

variable "bucket_name" {
  description = "Nombre único del bucket S3"
  type        = string
  default     = "mi-web-kc-tunombre-2026"
}