
# Automated AWS Infrastructure Provisioning and Configuration Management

A Cloud and DevOps project focused on automating AWS infrastructure provisioning, server configuration, and containerized application deployment using Terraform, Ansible, Docker, and GitHub Actions.

## Project Objectives

- Automate AWS infrastructure provisioning using Terraform.
- Organize infrastructure into reusable modules.
- Automate Ubuntu server configuration using Ansible.
- Containerize a web application using Docker.
- Integrate automated validation and security scanning into CI.

## Technology Stack

| Technology | Purpose |
|---|---|
| AWS | Cloud infrastructure |
| Terraform | Infrastructure as Code |
| Ansible | Configuration management |
| Docker | Containerization |
| Nginx | Web server |
| GitHub Actions | CI automation |
| Checkov | IaC security scanning |
| Gitleaks | Secret detection |
| Trivy | Container vulnerability scanning |

## Architecture

See [Architecture Documentation](docs/architecture.md).

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[GitHub Actions]

    C --> D[Terraform Validation]
    C --> E[Checkov]
    C --> F[Gitleaks]
    C --> G[Docker Build and Trivy]

    D --> H[Validated Terraform Configuration]

    H -. Planned AWS provisioning .-> I[AWS VPC]
    I --> J[Public Subnet and EC2]
    I --> K[Private Subnet]

    J --> L[Ansible Configuration]
    L --> M[Docker]
    M --> N[Nginx Web Application]
```

## Project Structure

```text
terraform-aws-automation/
├── .github/workflows/
├── ansible/
├── app/
├── aws-infrastructure/
│   └── modules/
│       ├── compute/
│       └── network/
├── docs/
├── local-lab/
└── README.md
```

## Infrastructure

The Terraform configuration defines:

- A custom VPC
- Public and private subnets
- Internet Gateway
- Route tables
- EC2 instance
- Security group

## Configuration Management

Ansible automates:

- Ubuntu package updates
- Docker installation
- Docker service configuration
- Application deployment

## Containerized Application

A custom Nginx-based web application is packaged using Docker.

Build:

```bash
docker build -t aws-automation-web:1.0 ./app
```

Run:

```bash
docker run -d --name aws-automation-container \
  -p 8080:80 aws-automation-web:1.0
```

Access:

http://localhost:8080

## DevSecOps Pipeline

GitHub Actions integrates:

1. Terraform formatting and validation
2. Checkov infrastructure security scanning
3. Gitleaks secret detection
4. Docker image build
5. Trivy container vulnerability scanning

Workflow location:

`.github/workflows/terraform.yml`

## Validation

Terraform:

```bash
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
```

Ansible:

```bash
ansible-inventory -i ansible/inventory.ini --list

ansible-playbook --syntax-check \
  -i ansible/inventory.ini ansible/playbook.yml
```

## Deployment Status

- Terraform configuration: validated.
- Ansible playbook: syntax-validated.
- Docker application: built and tested locally.
- GitHub Actions: Terraform CI successfully executed; subsequent security scans are subject to their latest workflow results.
- AWS deployment: not yet performed.

Actual AWS deployment requires an AWS account, credentials, and a review of potential infrastructure costs.
