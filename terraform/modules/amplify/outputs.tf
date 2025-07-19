output "app_id" {
  description = "ID of the Amplify app"
  value       = aws_amplify_app.frontend.id
}

output "app_arn" {
  description = "ARN of the Amplify app"
  value       = aws_amplify_app.frontend.arn
}

output "default_domain" {
  description = "Default domain for the Amplify app"
  value       = aws_amplify_app.frontend.default_domain
}

output "production_branch" {
  description = "Production branch name"
  value       = aws_amplify_branch.main.branch_name
}

output "website_url" {
  description = "Website URL"
  value       = "https://pfa.verlockt.com"
}