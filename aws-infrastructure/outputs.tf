output "vpc_id" {
  description = "Created VPC ID"
  value       = module.network.vpc_id
}

output "public_subnet_id" {
  description = "Public subnet ID"
  value       = module.network.public_subnet_id
}

output "private_subnet_id" {
  description = "Private subnet ID"
  value       = module.network.private_subnet_id
}

output "internet_gateway_id" {
  description = "Internet Gateway ID"
  value       = module.network.internet_gateway_id
}

output "ec2_instance_id" {
  description = "EC2 instance ID"
  value       = module.compute.instance_id
}

output "ec2_public_ip" {
  description = "EC2 public IP address"
  value       = module.compute.instance_public_ip
}

output "ec2_private_ip" {
  description = "EC2 private IP address"
  value       = module.compute.instance_private_ip
}

output "ec2_security_group_id" {
  description = "EC2 security group ID"
  value       = module.compute.security_group_id
}

output "ec2_ami_id" {
  description = "Ubuntu AMI ID"
  value       = module.compute.ami_id
}
