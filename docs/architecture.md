
# AWS Infrastructure Automation — Architecture

## 1. Project Overview

This project automates the provisioning, configuration,
and containerization of an AWS-based infrastructure.

It combines Infrastructure as Code, configuration management,
containerization, and DevSecOps automation.

## 2. Architecture Components

### Infrastructure Provisioning — Terraform

Terraform manages the AWS infrastructure through reusable modules.

Network module:
- AWS VPC
- Public and private subnets
- Internet Gateway
- Route tables
- Route table associations

Compute module:
- Ubuntu EC2 instance
- EC2 security group
- Restricted SSH access
- Public HTTP access
- Encrypted root volume
- IMDSv2 enforcement

### Configuration Management — Ansible

Ansible configures the Ubuntu EC2 instance.

Automated operations:
- Update package repositories
- Install Docker
- Enable and start Docker
- Prepare application directory
- Deploy the Nginx application container

### Containerization — Docker

The web application is packaged into a Docker image
using the official Nginx Alpine base image.

The application is exposed locally through port 8080
and uses port 80 inside the container.

### DevSecOps — GitHub Actions

The CI workflow automates:

- Terraform formatting and validation
- Checkov Infrastructure-as-Code scanning
- Gitleaks repository secret detection
- Docker image building
- Trivy container vulnerability scanning

## 3. Execution Flow

1. Infrastructure is defined in Terraform.
2. Terraform provisions the AWS network and compute resources.
3. Ansible configures the Ubuntu EC2 instance.
4. Docker runs the containerized Nginx application.
5. GitHub Actions validates and scans repository changes.

## 4. Security Considerations

- SSH access is restricted to an approved IP range.
- HTTP traffic is allowed for the web application.
- EC2 root storage encryption is enabled.
- IMDSv2 is required.
- Checkov scans Terraform configurations.
- Gitleaks checks repository history for secrets.
- Trivy scans the Docker image for vulnerabilities.

## 5. Deployment Status

Terraform, Ansible syntax, and the Docker application
have been prepared and validated in their respective environments.

The Docker application has been tested locally.

AWS infrastructure deployment has not yet been performed.
Actual deployment requires AWS credentials and a cost review.
