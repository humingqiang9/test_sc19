# Define required providers
terraform {
  required_providers {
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

# Define a random string for the filename
resource "random_string" "filename" {
  length  = 12
  special = false
  upper   = false
}

# Define the output for public IP
# Note: This assumes you have an AWS instance or other resource with a public IP
# Replace aws_instance.example.public_ip with your actual resource reference
output "public_ip" {
  value = var.public_ip_address != "" ? var.public_ip_address : "127.0.0.1"  # Default to localhost if no IP provided
  description = "Public IP address"
  
  # Use provisioner to save the IP to a file with random name
  # Note: This would typically be done in a resource, not an output
}

# Variable to accept the public IP value
variable "public_ip_address" {
  type        = string
  description = "The public IP address to save to file"
  default     = ""
}

# Resource to save the public IP to a file with random name
resource "local_file" "public_ip_file" {
  content  = var.public_ip_address != "" ? var.public_ip_address : "127.0.0.1"
  filename = "${path.root}/${random_string.filename.result}.txt"
}