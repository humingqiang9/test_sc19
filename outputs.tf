# Definir una salida para la IP pública
output "public_ip" {
  value = aws_instance.example.public_ip
  description = "IP pública de la instancia"
}