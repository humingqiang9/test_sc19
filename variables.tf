variable "region" {
  description = "Región de AWS para los recursos"
  type        = string
  default     = "us-east-1"
}

variable "ami_id" {
  description = "ID de la AMI para la instancia"
  type        = string
  default     = "ami-0c55b159cbfafe1d0"
}

variable "instance_type" {
  description = "Tipo de instancia"
  type        = string
  default     = "t2.micro"
}