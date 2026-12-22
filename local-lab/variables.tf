variable "container_name" {
  description = "Name of the Nginx container"
  type        = string
  default     = "my-nginx"
}

variable "container_port" {
  description = "Port exposed on localhost"
  type        = number
  default     = 8081
}

variable "network_name" {
  description = "Name of the Docker network"
  type        = string
  default     = "terraform-lab-network"
}