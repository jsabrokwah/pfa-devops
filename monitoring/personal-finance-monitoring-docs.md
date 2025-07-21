# Personal Finance Monitoring Setup

This document provides a complete overview of the monitoring stack configured for the Personal Finance project. It covers the tools used, installation steps, integrations, and usage details for the DevOps team.

---

## Monitoring Architecture

The monitoring stack is built using:

1. **Grafana** - Visualization and alerting platform, integrated with CloudWatch.
2. **AWS CloudWatch** - Default source for AWS infrastructure metrics (EC2, ECS, RDS, etc.).
3. **CloudWatch Logs** - Centralized application and infrastructure log source for Grafana.

---

## EC2 Monitoring Node

The central monitoring server is an EC2 instance provided by the team:

- **Instance Name:** `pfa-dev-monitoring`
- **Instance ID:** `i-069a9a3d9b34704be`
- **Region:** `eu-west-1a`
- **IP Address:** `18.201.37.250`
- **Key:** `pfa-management-key.pem`

Grafana is hosted here in a Docker container.

---

## Setup Steps

### 1. Prerequisites

- SSH into the monitoring instance:
  ```bash
  ssh -i ~/Downloads/pfa-management-key.pem ubuntu@18.201.37.250
  ```
- Ensure Docker and Docker Compose are installed.

### 2. Directory Structure

The monitoring setup follows this structure:

```
monitoring/
├── ec2-backend
│   ├── main.tf
│   ├── outputs.tf
│   ├── user-data.sh
│   └── variables.tf
├── grafana_dashboard.tf
├── grafana_datasource.tf
├── grafana_provision.tf
├── personal-finance-monitoring-docs.md
├── provider_grafana.tf
├── provider.tf
├── sns-webhook
│   ├── lambda
│   ├── lambda.zip
│   ├── main.tf
│   ├── outputs.tf
│   ├── terraform.tfstate
│   ├── terraform.tfstate.backup
│   └── variables.tf
├── terraform.tfstate
└── terraform.tfstate.backup
```

### 3. Grafana Setup

- Grafana runs on the `pfa-dev-monitoring` EC2 instance.
- Integrated with AWS CloudWatch as a data source (named: `pfa-aws-cloudwatch`).
- Grafana is internally accessible for the DevOps team.

### 4. CloudWatch Integration

- Configured CloudWatch as a data source in Grafana.
- Metrics visualized:
  - EC2 CPU, memory, and network usage
  - ECS service metrics
  - RDS performance (where applicable)

### 5. Alerts and Dashboards

- Created Grafana alerts for:
  - EC2 CPU threshold breaches
  - Application latency (based on CloudWatch metrics)

- Dashboards are maintained within Grafana for internal use.

---

## Screenshots

![Grafana Dashboard](./grafana_images/pfa-monitoring-dashboard_1.png)
![Grafana Dashboard](./grafana_images/pfa-monitoring-dashboard_2.png)
![Grafana Dashboard](./grafana_images/pfa-monitoring-dashboard_3.png)
---

## Frontend Link

- **Frontend Application:** [https://www.pfa.verlockt.com](https://www.pfa.verlockt.com)

---
