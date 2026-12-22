variable "project_name" {
  description = "Name of the infrastructure project"
  type        = string
  default     = "terraform-aws-automation"
}

variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "Public subnet CIDR"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "Private subnet CIDR"
  type        = string
  default     = "10.0.2.0/24"
}

variable "availability_zone" {
  description = "Availability zone for the subnets"
  type        = string
  default     = "us-east-1a"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "development"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ssh_allowed_cidr" {
  description = "IP range allowed to access EC2 through SSH"
  type        = string

  # Documentation-only IP for validation.
  # Replace with your real public IP /32 before deployment.
  default = "203.0.113.10/32"
}

variable "key_name" {
  description = "Name of an existing AWS EC2 key pair"
  type        = string
  default     = null
  nullable    = true
}
