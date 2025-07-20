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
        alert = {
          name = "High CPU Utilization"
          conditions = [
            {
              evaluator = { type = "gt", params = [80] }
              operator  = { type = "and" }
              query     = { refId = "A" }
              reducer   = { type = "avg" }
              type      = "query"
            }
          ]
          executionErrorState = "alerting"
          frequency = "60s"
          handler   = 1
          message   = "CPU Utilization is above 80%!"
          noDataState = "no_data"
        }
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
        alert = {
          name = "Low RDS Connections"
          conditions = [
            {
              evaluator = { type = "lt", params = [1] }
              operator  = { type = "and" }
              query     = { refId = "B" }
              reducer   = { type = "min" }
              type      = "query"
            }
          ]
          executionErrorState = "alerting"
          frequency = "60s"
          handler   = 1
          message   = "RDS connections dropped below 1!"
          noDataState = "no_data"
        }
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
        alert = {
          name = "High 4XX Responses"
          conditions = [
            {
              evaluator = { type = "gt", params = [10] }
              operator  = { type = "and" }
              query     = { refId = "C" }
              reducer   = { type = "sum" }
              type      = "query"
            }
          ]
          executionErrorState = "alerting"
          frequency = "60s"
          handler   = 1
          message   = "ALB 4XX responses exceeded 10 in 5 minutes!"
          noDataState = "no_data"
        }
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
        alert = {
          name = "Low Network Packets In"
          conditions = [
            {
              evaluator = { type = "lt", params = [100] }
              operator  = { type = "and" }
              query     = { refId = "D" }
              reducer   = { type = "sum" }
              type      = "query"
            }
          ]
          executionErrorState = "alerting"
          frequency = "60s"
          handler   = 1
          message   = "Network packets in dropped below 100!"
          noDataState = "no_data"
        }
      },

      {
        title = "Amplify Build Status"
        type  = "timeseries"
        gridPos = { x = 0, y = 16, w = 12, h = 8 }
        datasource = "pfa-aws-cloudwatch"
        targets = [
          {
            region     = "eu-west-1"
            namespace  = "AWS/Amplify"
            metricName = "Builds"
            dimensions = {
              AppId = "your-amplify-app-id"
              BranchName = "main"
            }
            statistic = "Sum"
            period    = 300
            refId     = "E"
          }
        ]
        alert = {
          name = "Amplify Build Failures"
          conditions = [
            {
              evaluator = { type = "gt", params = [0] }
              operator  = { type = "and" }
              query     = { refId = "E" }
              reducer   = { type = "sum" }
              type      = "query"
            }
          ]
          executionErrorState = "alerting"
          frequency = "60s"
          handler   = 1
          message   = "Amplify build failures detected!"
          noDataState = "no_data"
        }
      }
    ]
  })
}