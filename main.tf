# Configuración de proveedores
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

provider "aws" {
  region = var.region
}

provider "random" {
}

provider "local" {
}

# Recurso de ejemplo que tendría una IP pública
resource "aws_instance" "example" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = "example-instance"
  }
}



# Generar un nombre de archivo aleatorio
resource "random_id" "file_suffix" {
  byte_length = 8
}

# Crear un archivo local con la IP pública y un nombre aleatorio
resource "local_file" "public_ip_file" {
  filename = "/workspace/ip_${random_id.file_suffix.hex}.txt"
  content  = aws_instance.example.public_ip
}