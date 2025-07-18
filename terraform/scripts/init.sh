#!/bin/bash

# Terraform initialization and workspace management script
set -e

ENVIRONMENT=${1:-dev}
AWS_PROFILE=${2:-pfa-iac}

if [[ ! "$ENVIRONMENT" =~ ^(dev|staging|prod)$ ]]; then
    echo "Error: Environment must be one of: dev, staging, prod"
    exit 1
fi

echo "Initializing Terraform for environment: $ENVIRONMENT"
echo "Using AWS profile: $AWS_PROFILE"

# Export AWS profile
export AWS_PROFILE=$AWS_PROFILE

# Initialize Terraform
terraform init

# Create or select workspace
if terraform workspace list | grep -q "$ENVIRONMENT"; then
    echo "Selecting existing workspace: $ENVIRONMENT"
    terraform workspace select $ENVIRONMENT
else
    echo "Creating new workspace: $ENVIRONMENT"
    terraform workspace new $ENVIRONMENT
fi

echo "Current workspace: $(terraform workspace show)"
echo "Terraform initialization complete!"

# Validate configuration
echo "Validating Terraform configuration..."
terraform validate

echo "Ready to plan/apply with: terraform plan -var-file=environments/$ENVIRONMENT.tfvars"