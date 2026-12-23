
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
