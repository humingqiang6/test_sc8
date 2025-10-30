# Define output for public IP
output "public_ip" {
  description = "Public IP address"
  value       = var.public_ip != "" ? var.public_ip : "127.0.0.1"
  sensitive   = false
}

# Define variable for public IP
variable "public_ip" {
  description = "Public IP address"
  type        = string
  default     = ""
}