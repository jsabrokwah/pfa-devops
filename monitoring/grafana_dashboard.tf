resource "grafana_dashboard" "pfa_overview" {
  config_json = jsonencode({
    title = "PFA Monitoring Overview"
    uid   = "pfa-overview"
    tags  = ["cloudwatch", "pfa", "overview"]
    timezone = "browser"
    schemaVersion = 37
    version = 1

    panels = [
      {
        title = "ECS CPU Utilization"
        type  = "timeseries"
        gridPos = { x = 0, y = 0, w = 12, h = 8 }
        datasource = "pfa-aws-cloudwatch"

        targets = [
          {
            region     = "eu-west-1"
            namespace  = "AWS/ECS"
            metricName = "CPUUtilization"
            dimensions = {
              ClusterName  = "pfa-dev-cluster"
              ServiceName  = "pfa-dev-service"
            }
            statistic = "Average"
            period    = 300
            refId     = "A"
          }
        ]
      },

      {
        title = "RDS Connections"
        type  = "timeseries"
        gridPos = { x = 12, y = 0, w = 12, h = 8 }
        datasource = "pfa-aws-cloudwatch"

        targets = [
          {
            region     = "eu-west-1"
            namespace  = "AWS/RDS"
            metricName = "DatabaseConnections"
            dimensions = {
              DBInstanceIdentifier = "your-rds-instance-id"
            }
            statistic = "Average"
            period    = 300
            refId     = "B"
          }
        ]
      },

      {
        title = "ALB 4XX Responses"
        type  = "timeseries"
        gridPos = { x = 0, y = 8, w = 12, h = 8 }
        datasource = "pfa-aws-cloudwatch"

        targets = [
          {
            region     = "eu-west-1"
            namespace  = "AWS/ApplicationELB"
            metricName = "HTTPCode_Target_4XX_Count"
            dimensions = {
              LoadBalancer = "your-alb-arn-suffix"
            }
            statistic = "Sum"
            period    = 300
            refId     = "C"
          }
        ]
      },

      {
        title = "VPC Network Packets In"
        type  = "timeseries"
        gridPos = { x = 12, y = 8, w = 12, h = 8 }
        datasource = "pfa-aws-cloudwatch"

        targets = [
          {
            region     = "eu-west-1"
            namespace  = "AWS/EC2"
            metricName = "NetworkPacketsIn"
            dimensions = {
              InstanceId = "your-instance-id"
            }
            statistic = "Sum"
            period    = 300
            refId     = "D"
          }
        ]
      }
    ]
  })
}
