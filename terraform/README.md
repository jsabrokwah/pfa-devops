# Personal Finance App - Terraform Infrastructure

This directory contains the complete Infrastructure as Code (IaC) configuration for the Personal Finance Application using Terraform.

## Architecture Overview

The infrastructure includes:
- **VPC** with public/private subnets across 2 AZs
- **ECS Fargate** for containerized Spring Boot application
- **RDS PostgreSQL** with Multi-AZ deployment
- **Application Load Balancer** for high availability
- **S3 bucket** for static assets storage
- **EC2 management instance** for administrative tasks
- **CloudWatch** monitoring and alerting

## Prerequisites

1. **AWS CLI** configured with `pfa-iac` profile
2. **Terraform** >= 1.0 installed
3. **S3 bucket** for Terraform state (create manually first)
4. **DynamoDB table** for state locking (create manually first)

### Initial Setup

Create the S3 bucket and DynamoDB table for Terraform backend:

```bash
# Create S3 bucket for state
aws s3 mb s3://pfa-terraform-state-bucket --profile pfa-iac

# Enable versioning
aws s3api put-bucket-versioning \
  --bucket pfa-terraform-state-bucket \
  --versioning-configuration Status=Enabled \
  --profile pfa-iac

# Create DynamoDB table for locking
aws dynamodb create-table \
  --table-name pfa-terraform-locks \
  --attribute-definitions AttributeName=LockID,AttributeType=S \
  --key-schema AttributeName=LockID,KeyType=HASH \
  --provisioned-throughput ReadCapacityUnits=5,WriteCapacityUnits=5 \
  --profile pfa-iac
```

## Directory Structure

```
terraform/
├── main.tf                 # Main configuration
├── variables.tf            # Variable definitions
├── outputs.tf             # Output definitions
├── terraform.tfvars.example # Example variables file
├── environments/          # Environment-specific configurations
│   ├── dev.tfvars
│   ├── staging.tfvars
│   └── prod.tfvars
├── modules/               # Terraform modules
│   ├── vpc/              # VPC and networking
│   ├── security/         # Security groups
│   ├── rds/              # Database
│   ├── ecs/              # Container service
│   ├── s3/               # Storage
│   ├── management/       # Management instance
│   └── monitoring/       # CloudWatch monitoring
└── scripts/              # Helper scripts
    ├── init.sh           # Initialize and setup workspaces
    └── deploy.sh         # Deploy infrastructure
```

## Usage

### 1. Initialize Terraform

```bash
# Initialize for development environment
./scripts/init.sh dev

# Initialize for staging environment
./scripts/init.sh staging

# Initialize for production environment
./scripts/init.sh prod
```

### 2. Configure Variables

Copy and customize the variables file:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` with your specific values:
- Database password
- Container image URL
- EC2 key pair name (optional)

### 3. Deploy Infrastructure

```bash
# Plan deployment
./scripts/deploy.sh dev plan

# Apply deployment
./scripts/deploy.sh dev apply

# Destroy infrastructure (use with caution)
./scripts/deploy.sh dev destroy
```

### 4. Manual Terraform Commands

```bash
# Select workspace
terraform workspace select dev

# Plan with environment-specific variables
terraform plan -var-file=environments/dev.tfvars

# Apply with environment-specific variables
terraform apply -var-file=environments/dev.tfvars

# Show current state
terraform show

# List resources
terraform state list
```

## Getting Outputs

```bash

# Select the desired workspace
terraform workspace select dev

# Get the desired output from the state. Replace "your_output_name" with the actual name of the output you want to retrieve.
terraform output <output_name>

```

## Workspaces

The configuration supports three environments using Terraform workspaces:

- **dev**: Development environment with minimal resources
- **staging**: Staging environment with moderate resources
- **prod**: Production environment with full resources

Each workspace maintains separate state files and can have different variable values.

## Environment Configurations

### Development (dev)
- VPC CIDR: 10.0.0.0/16
- RDS: db.t3.micro
- ECS: 1 task, 256 CPU, 512 MB memory
- Management: t3.micro

### Staging (staging)
- VPC CIDR: 10.1.0.0/16
- RDS: db.t3.small
- ECS: 2 tasks, 512 CPU, 1024 MB memory
- Management: t3.small

### Production (prod)
- VPC CIDR: 10.2.0.0/16
- RDS: db.t3.medium
- ECS: 3 tasks, 1024 CPU, 2048 MB memory
- Management: t3.medium

## Key Outputs

After deployment, important outputs include:

- **alb_dns_name**: Load balancer DNS for application access
- **ecr_repository_url**: ECR repository for container images
- **db_endpoint**: Database connection endpoint
- **s3_bucket_name**: S3 bucket for static assets
- **management_instance_id**: Management server instance ID

## Security Features

- **Encryption**: All data encrypted at rest and in transit
- **Network isolation**: Private subnets for application and database
- **IAM roles**: Least privilege access for ECS tasks
- **Security groups**: Restrictive ingress/egress rules
- **Multi-AZ**: High availability for database

## Monitoring

- **CloudWatch Dashboard**: Comprehensive metrics visualization
- **CloudWatch Alarms**: Automated alerting for key metrics
- **SNS Topic**: Alert notifications
- **Enhanced Monitoring**: Detailed RDS metrics

## Best Practices Implemented

- **Modular design**: Reusable modules for each component
- **State management**: Remote state with locking
- **Environment separation**: Workspace-based environments
- **Variable validation**: Input validation for critical parameters
- **Resource tagging**: Consistent tagging strategy
- **Security**: Encryption, IAM roles, and network isolation
- **High availability**: Multi-AZ deployment
- **Auto-scaling**: ECS service auto-scaling policies
- **Monitoring**: Comprehensive observability setup

## Troubleshooting

### Common Issues

1. **State lock errors**: Check DynamoDB table exists and is accessible
2. **Permission errors**: Verify AWS profile has necessary permissions
3. **Resource conflicts**: Ensure unique resource names across environments
4. **Backend errors**: Verify S3 bucket exists and is accessible

### Useful Commands

```bash
# Force unlock state (use carefully)
terraform force-unlock LOCK_ID

# Import existing resources
terraform import aws_instance.example i-1234567890abcdef0

# Refresh state
terraform refresh -var-file=environments/dev.tfvars

# Show workspace list
terraform workspace list
```

## CI/CD Integration

The outputs from this Terraform configuration are designed to integrate with CI/CD pipelines:

- **ECR repository URL** for container image pushes
- **ECS cluster/service names** for deployment updates
- **Load balancer DNS** for health checks and testing
- **S3 bucket name** for static asset uploads

## Cost Optimization

- **Auto-scaling**: ECS tasks scale based on demand
- **Spot instances**: ECS supports Fargate Spot for cost savings
- **S3 lifecycle**: Automatic transition to cheaper storage classes
- **Right-sizing**: Environment-specific resource sizing
- **Reserved instances**: Consider for production RDS and EC2

## Support

For issues or questions:
1. Check CloudWatch logs for application errors
2. Review Terraform state for resource status
3. Use AWS Console for detailed resource inspection
4. Check security group rules for connectivity issues