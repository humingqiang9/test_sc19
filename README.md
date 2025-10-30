# Configuración de Terraform para IP Pública

Este proyecto define una configuración de Terraform que:

1. Crea una instancia EC2 en AWS
2. Define una salida que muestra la IP pública de la instancia
3. Guarda la IP pública en un archivo con nombre aleatorio

## Archivos

- `main.tf`: Configuración principal de Terraform
- `variables.tf`: Variables configurables
- `outputs.tf`: Definición de salidas

## Uso

1. Inicializar Terraform:
   ```bash
   terraform init
   ```

2. Planificar la infraestructura:
   ```bash
   terraform plan
   ```

3. Aplicar la configuración:
   ```bash
   terraform apply
   ```

4. La IP pública se mostrará como salida y se guardará en un archivo con nombre como `ip_<hash>.txt`

## Variables

- `region`: Región de AWS (por defecto: us-east-1)
- `ami_id`: ID de la AMI para la instancia (por defecto: ami-0c55b159cbfafe1d0)
- `instance_type`: Tipo de instancia (por defecto: t2.micro)