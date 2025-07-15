resource "grafana_data_source" "cloudwatch" {
  name     = "pfa-aws-cloudwatch"
  type     = "cloudwatch"
  is_default = false

  json_data_encoded = jsonencode({
    authType        = "default"
    defaultRegion   = "eu-west-1"
  })
}
