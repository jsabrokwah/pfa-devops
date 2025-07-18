# Grafana CloudWatch Logs Integration Guide

This guide explains how to configure Grafana to scrape application logs and other CloudWatch logs from your AWS infrastructure.

## Prerequisites

1. Grafana instance with CloudWatch data source already configured
2. AWS credentials with permissions to access CloudWatch Logs
3. Terraform deployment completed with CloudWatch Log Group outputs available

## Available CloudWatch Log Groups

### ECS Application Logs

After deploying the infrastructure, you can get the ECS CloudWatch Log Group information from Terraform outputs:

```bash
terraform output ecs_cloudwatch_log_group_name
terraform output ecs_cloudwatch_log_group_arn
```

The ECS CloudWatch Log Group name should be in the format: `/ecs/{name_prefix}`

#### ECS Log Streams

The ECS tasks are configured to send logs to CloudWatch with the following stream prefixes:

- Backend application logs: `backend`
- Redis logs: `redis`

### Other AWS Service Logs

In addition to ECS logs, you can integrate the following CloudWatch logs into Grafana:

1. **VPC Flow Logs**: Network traffic logs for your VPC
   - Log Group: `/aws/vpc/flowlogs`

2. **RDS Logs**: Database logs from your RDS instance
   - Log Group: `/aws/rds/instance/{rds_instance_id}/postgresql`
   - Log Group: `/aws/rds/instance/{rds_instance_id}/error`

3. **Lambda Logs**: If you have Lambda functions
   - Log Group: `/aws/lambda/{function_name}`

4. **CloudTrail Logs**: AWS API activity logs
   - Log Group: `CloudTrail/DefaultLogGroup`

5. **ALB Access Logs**: Access logs from your Application Load Balancer
   - These are stored in S3 but can be queried via Athena and visualized in Grafana

## Configuring Grafana to Query CloudWatch Logs

1. **Access your Grafana dashboard**

2. **Verify CloudWatch data source**:
   - Navigate to Configuration > Data Sources
   - Ensure your CloudWatch data source is properly configured with AWS credentials that have permissions to read CloudWatch Logs

3. **Create a new dashboard or panel**:
   - Click "Create" > "Dashboard"
   - Add a new panel
   - Select "CloudWatch" as the data source

4. **Configure the CloudWatch Logs query**:
   - In the query editor, select "Logs" as the query mode
   - Select the appropriate AWS Region
   - Select the Log Group name (e.g., `/ecs/personal-finance`)
   - Use CloudWatch Logs Insights query syntax to filter and display logs

## Example CloudWatch Logs Insights Queries

### ECS Application Logs

**View all backend application logs**:
```
fields @timestamp, @message
| filter @logStream like /backend/
| sort @timestamp desc
| limit 1000
```

**View all Redis logs**:
```
fields @timestamp, @message
| filter @logStream like /redis/
| sort @timestamp desc
| limit 1000
```

**Filter for error logs**:
```
fields @timestamp, @message
| filter @message like /ERROR/
| sort @timestamp desc
| limit 1000
```

**View logs from a specific time period**:
```
fields @timestamp, @message
| filter @timestamp > timestamp '2023-01-01 00:00:00' and @timestamp < timestamp '2023-01-02 00:00:00'
| sort @timestamp desc
| limit 1000
```

### RDS Logs

**Query PostgreSQL logs**:
```
fields @timestamp, @message
| sort @timestamp desc
| limit 1000
```

**Filter for slow queries**:
```
fields @timestamp, @message
| filter @message like /duration:/
| sort @timestamp desc
| limit 1000
```

### VPC Flow Logs

**View rejected traffic**:
```
fields @timestamp, srcAddr, dstAddr, srcPort, dstPort, action
| filter action="REJECT"
| sort @timestamp desc
| limit 1000
```

**View traffic by source IP**:
```
stats sum(bytes) as bytesTransferred by srcAddr
| sort bytesTransferred desc
| limit 20
```

## Creating a Comprehensive Monitoring Dashboard

To create a comprehensive monitoring dashboard that includes both metrics and logs:

1. **Create a new dashboard**

2. **Add metric panels**:
   - ECS CPU and Memory utilization
   - RDS metrics (CPU, connections, memory)
   - ALB metrics (request count, response time, error rates)

3. **Add log panels**:
   - Application error logs
   - RDS error logs
   - ALB access logs (via Athena)

4. **Create a unified view**:
   - Arrange panels in logical groups
   - Use variables to filter by time range, service, or environment
   - Add annotations for deployments or infrastructure changes

## Setting Up Log-Based Alerts

You can set up alerts based on log patterns:

1. **Create a Grafana alert rule**:
   - Navigate to Alerting > Alert rules
   - Create a new alert rule
   - Use a CloudWatch Logs query that counts occurrences of specific patterns

2. **Example alert queries**:

   **Alert on application errors**:
   ```
   fields @timestamp, @message
   | filter @message like /ERROR/
   | stats count() as errorCount
   | filter errorCount > 10
   ```

   **Alert on failed login attempts**:
   ```
   fields @timestamp, @message
   | filter @message like /Failed login/
   | stats count() as failedLogins by srcIp
   | filter failedLogins > 5
   ```

## Troubleshooting

If logs are not appearing in Grafana:

1. Verify that the services are running and generating logs
2. Check that the CloudWatch Log Groups exist and contain log streams
3. Ensure your AWS credentials have sufficient permissions to read CloudWatch Logs
4. Verify the correct region is selected in the Grafana CloudWatch data source
5. Check for any filtering that might be excluding the logs you're looking for

## Additional Resources

- [Grafana CloudWatch data source documentation](https://grafana.com/docs/grafana/latest/datasources/cloudwatch/)
- [CloudWatch Logs Insights query syntax](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CWL_QuerySyntax.html)
- [AWS CloudWatch Logs documentation](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/WhatIsCloudWatchLogs.html)
- [Grafana alerting documentation](https://grafana.com/docs/grafana/latest/alerting/)