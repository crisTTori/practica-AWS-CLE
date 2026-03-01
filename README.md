# Práctica Final AWS - Web hosting en bucket S3

Despliegue de un website estático en un bucket S3 de AWS usando Terraform.

## ¿Qué hace este proyecto?

Este repositorio contiene una plantilla de Terraform que despliega automáticamente un website estático en AWS. Al ejecutarla se crea:

- Un bucket S3 en la región de Irlanda (`eu-west-1`) configurado para servir contenido web
- Las políticas necesarias para que el sitio sea accesible públicamente
- Una página de inicio (`index.html`) y una página de error (`error.html`) subidas al bucket
- Un output con la URL del sitio web una vez desplegado

## Estructura del proyecto

![Esquema de la práctica](docs/esquema.png)

```
.
├── web/
│   ├── index.html       # Página principal del sitio web
│   └── error.html       # Página de error 404
├── docs/
│   └── esquema.png      # Esquema de la infraestructura
├── provider.tf          # Configuración del provider de AWS y la región
├── variables.tf         # Variables reutilizables (región y nombre del bucket)
├── main.tf              # Recursos principales (bucket, políticas, archivos)
├── outputs.tf           # Output con la URL del website
├── .gitignore           # Archivos ignorados por git
└── README.md
```

## Requisitos previos

Antes de ejecutar este proyecto necesitas tener instalado y configurado lo siguiente:

- [Terraform](https://developer.hashicorp.com/terraform/install) (versión 1.0 o superior)
- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) configurado con tus credenciales

Para configurar tus credenciales de AWS ejecuta:

```bash
aws configure
```

Te pedirá tu `AWS Access Key ID`, `AWS Secret Access Key`, la región por defecto y el formato de salida.

## Cómo desplegarlo

**1. Clona el repositorio**

```bash
git clone https://github.com/KeepCodingCloudDevops13/practica-aws-cle
cd practica-aws-cle
```

**2. Cambia el nombre del bucket**

Abre el archivo `variables.tf` y cambia el valor de `bucket_name` por uno único, ya que los nombres de buckets en S3 son únicos a nivel global en AWS:

```hcl
variable "bucket_name" {
  default = "mi-web-kc-tunombre-2026""  # Cámbialo por el tuyo
}
```

**3. Inicializa Terraform**

Esto descarga el provider de AWS necesario para ejecutar la plantilla:

```bash
terraform init
```

**4. Revisa qué va a crear**

Este comando muestra un resumen de todos los recursos que se van a crear antes de hacerlo:

```bash
terraform plan
```

**5. Despliega la infraestructura**

```bash
terraform apply
```

Terraform te pedirá confirmación, escribe `yes` y pulsa Enter. Al terminar verás el output con la URL de tu web:

```
Outputs:

url_de_mi_web = "mi-web-kc-tunombre-2026".s3-website-eu-west-1.amazonaws.com"
```

## Cómo probarlo

Copia la URL del output y ábrela en un navegador en modo incógnito para evitar problemas de caché.

Para probar la página de error, añade a la URL cualquier ruta que no exista, por ejemplo:

```
http://tu-bucket.s3-website-eu-west-1.amazonaws.com/pagina-que-no-existe.html
```

## Cómo destruir la infraestructura

Cuando quieras eliminar todos los recursos creados en AWS para no generar costes:

```bash
terraform destroy
```