
## Infrastructure Components

The AWS infrastructure is provisioned using modular Terraform configurations.

### Networking
- Custom AWS VPC
- Public and private subnets
- Internet Gateway
- Public and private route tables

### Compute
- Ubuntu EC2 instance configuration
- Dedicated EC2 security group
- Restricted SSH access
- Public HTTP access
- Encrypted root EBS volume
- IMDSv2 enforcement

### Infrastructure Quality
- Terraform input validation
- Consistent resource tagging
- Modular infrastructure architecture
- Automated Terraform formatting and validation
- PowerShell validation script

## Validation

From the aws-infrastructure directory, execute:

```powershell
.\scripts\validate.ps1
```

This checks Terraform formatting, initializes the configuration
without configuring a remote backend, and validates the configuration.

Note: Validation does not deploy AWS resources.



## Configuration Management with Ansible

Ansible automates the configuration of the Ubuntu EC2 instance.

### Automated tasks
- Update Ubuntu package repositories.
- Install Docker.
- Enable Docker at system startup.
- Start the Docker service.
- Add the Ubuntu user to the Docker group.
- Verify Docker installation.

### Inventory
The Ansible inventory defines the future AWS EC2 target,
SSH connection settings, and private key location.

### Validation

```bash
ansible-inventory -i ansible/inventory.ini --list

ansible-playbook --syntax-check \
  -i ansible/inventory.ini ansible/playbook.yml
```

Note: The playbook is prepared and syntax-validated.
Execution requires a provisioned EC2 instance and valid SSH credentials.


## Docker Application

A lightweight Nginx web application is containerized using Docker.

### Application components
- Custom HTML landing page
- Nginx Alpine base image
- Dockerfile for image creation
- Local container execution
- HTTP access through port 8080

### Build the Docker image

```bash
cd app
docker build -t aws-automation-web:1.0 .
```

### Run the application

```bash
docker run -d \
  --name aws-automation-container \
  -p 8080:80 \
  aws-automation-web:1.0
```

Access the application at:

http://localhost:8080

### Ansible Deployment

Ansible uses the community.docker collection to:
- Install Docker and its Python SDK.
- Copy the HTML application to the EC2 instance.
- Pull the Nginx image.
- Deploy and manage the Docker container.

Install the collection:

```bash
ansible-galaxy collection install -r ansible/requirements.yml
```

Validate the playbook:

```bash
ansible-playbook --syntax-check \
  -i ansible/inventory.ini ansible/playbook.yml
```

Note: Actual EC2 deployment requires a provisioned AWS instance and valid SSH credentials.


## Continuous Integration with GitHub Actions

The project uses GitHub Actions to automatically validate Terraform
configurations whenever changes are pushed to the main branch
or a pull request targets main.

### CI Pipeline

1. Checkout the repository.
2. Set up Terraform.
3. Check Terraform formatting.
4. Initialize Terraform modules and providers.
5. Validate Terraform configurations.

### Workflow

Location: `.github/workflows/terraform.yml`

The workflow uses a GitHub-hosted Ubuntu runner and does not
require AWS credentials or deploy infrastructure.

### Execution

The pipeline runs automatically on:
- Pushes to main.
- Pull requests targeting main.
- Manual workflow dispatch.


## Infrastructure Security with Checkov

Checkov is integrated into the GitHub Actions CI pipeline to
scan AWS Terraform configurations for security misconfigurations.

### Security checks
- AWS infrastructure security policies
- Security group configurations
- EC2 instance security
- Storage encryption
- Network security best practices

### Integration
Workflow: `.github/workflows/terraform.yml`

Checkov scans the `aws-infrastructure` directory using the
Terraform framework.

Security findings are reviewed and remediated before the
security scan is configured as a mandatory CI check.


## DevSecOps Security Scanning

The GitHub Actions pipeline integrates automated security tools.

### Gitleaks
Scans repository files and Git history for exposed credentials,
API keys, passwords, and other sensitive information.

### Trivy
Scans the Docker application image for known vulnerabilities
in operating-system packages and application dependencies.

### Security pipeline
- Terraform validation
- Checkov Infrastructure-as-Code scanning
- Gitleaks secret detection
- Docker image build
- Trivy container vulnerability scanning

The initial security scans report findings for review.
Security enforcement is tightened after remediation.
