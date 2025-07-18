# SNS Webhook for Grafana Alerts

This module deploys:
- A Lambda (`pfa-grafana-alert-webhook`) that receives POST requests from Grafana
- An API Gateway endpoint for Grafana to send alerts
- Publishes alerts to SNS topic: `arn:aws:sns:eu-west-1:825765383386:pfa-monitoring-alerts`

## Current Issues
- API Gateway returns `500 Internal Server Error` when tested.
- The Lambda is deployed, but logs show no invocation (might be handler mismatch or packaging issue).
- Code currently in `lambda/index.js` is minimal for debugging.

## Next Steps
1. Verify Lambda `handler` matches `index.handler` in `main.tf`.
2. Add logging to confirm API Gateway triggers Lambda.
3. Gradually reintroduce SNS publishing code once base function responds with `200 OK`.

## Deployment
```bash
cd monitoring/sns-webhook
terraform init
terraform apply
