# Lista de instancias definidas en HCL
variable "instances" {
  description = "Lista de instancias a crear"
  type        = list(object({
    name   = string
    type   = string
    region = string
  }))
  default = [
    {
      name   = "instance-1"
      type   = "t2.micro"
      region = "us-east-1"
    },
    {
      name   = "instance-2"
      type   = "t2.small"
      region = "us-west-2"
    },
    {
      name   = "instance-3"
      type   = "t3.medium"
      region = "eu-west-1"
    }
  ]
}