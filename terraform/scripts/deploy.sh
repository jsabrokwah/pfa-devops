#!/bin/bash

# Terraform deployment script
set -e

ENVIRONMENT=${1:-dev}
ACTION=${2:-plan}
AWS_PROFILE=${3:-pfa-iac}

if [[ ! "$ENVIRONMENT" =~ ^(dev|staging|prod)$ ]]; then
    echo "Error: Environment must be one of: dev, staging, prod"
    exit 1
fi

if [[ ! "$ACTION" =~ ^(plan|apply|destroy)$ ]]; then
    echo "Error: Action must be one of: plan, apply, destroy"
    exit 1
fi

echo "Running Terraform $ACTION for environment: $ENVIRONMENT"
echo "Using AWS profile: $AWS_PROFILE"

# Export AWS profile
export AWS_PROFILE=$AWS_PROFILE

# Ensure we're in the correct workspace
terraform workspace select $ENVIRONMENT

# Run the specified action
case $ACTION in
    plan)
        terraform plan -var-file=environments/$ENVIRONMENT.tfvars
        ;;
    apply)
        terraform apply -var-file=environments/$ENVIRONMENT.tfvars
        ;;
    destroy)
        echo "WARNING: This will destroy all resources in $ENVIRONMENT environment!"
        read -p "Are you sure? (yes/no): " confirm
        if [[ $confirm == "yes" ]]; then
            terraform destroy -var-file=environments/$ENVIRONMENT.tfvars
        else
            echo "Destroy cancelled."
            exit 0
        fi
        ;;
esac