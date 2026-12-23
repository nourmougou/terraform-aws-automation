
variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "subnet_id" {
  description = "Public subnet ID where EC2 will be deployed"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID associated with the security group"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
  validation {
    condition     = length(var.instance_type) > 0
    error_message = "The EC2 instance type cannot be empty."
  }
}

variable "ssh_allowed_cidr" {
  description = "CIDR allowed to access SSH"
  type        = string

  validation {
    condition = (
      can(cidrhost(var.ssh_allowed_cidr, 0)) &&
      var.ssh_allowed_cidr != "0.0.0.0/0"
    )
    error_message = "Provide a valid CIDR block that does not allow SSH from everyone."
  }
}

variable "key_name" {
  description = "Name of an existing EC2 key pair"
  type        = string
  default     = null
  nullable    = true
}
