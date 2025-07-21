# personal-finance-devops
This is the repo for IaC, CaC, CI/CD files, and all devops works

### Useful working links 
1. Frontend App: [https://www.pfa.verlockt.com](https://www.pfa.verlockt.com)  

## Centralized GitHub Actions Workflows

This repository uses the "trigger workflow and wait" pattern to consolidate GitHub Actions workflows across all repositories in the Personal Finance project. See [CICD-Workflow.md](CICD-Workflow.md) for more information.

## Infrastructure as Code (IaC)

### Terraform
The Terraform configuration for the Personal Finance project is located in the [terraform](terraform) directory.
Refer to the [Infrastructure Architecture](infrastructure_architecture.md) for detailed description of the infrastructure.

## Monitoring and Observability

### Grafana Integration

- [CloudWatch-Grafana Logs Integration Guide](grafana-cloudwatch-logs-integration.md) - How to configure Grafana to scrape application logs from the ECS cluster and metrics of the infrastructure from AWS CloudWatch.
