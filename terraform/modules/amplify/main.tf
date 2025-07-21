resource "aws_amplify_app" "frontend" {
  name         = "${var.name_prefix}-frontend"
  repository   = "https://github.com/AmaliTech-Training-Academy/personal-finance-frontend"
  platform     = "WEB"
  
  # GitHub access token for repository access
  access_token = var.github_access_token
  
  build_spec = <<-EOT
version: 1
frontend:
  phases:
    preBuild:
      commands:
        - npm ci --cache .npm --prefer-offline
    build:
      commands:
        - npm run build
  artifacts:
    baseDirectory: dist/personal-finance-frontend/browser
    files:
      - '**/*'
  cache:
    paths:
      - .npm/**/*
EOT

  enable_branch_auto_build      = false
  enable_branch_auto_deletion   = false
  enable_basic_auth             = false
  enable_auto_branch_creation   = false

  environment_variables = {
    apiUrl = var.backend_url
  }

  custom_rule {
    source = "https://pfa.verlockt.com"
    target = "https://www.pfa.verlockt.com"
    status = "302"
  }

  custom_rule {
    source = "https://verlockt.com"
    target = "https://www.verlockt.com"
    status = "302"
  }

  custom_rule {
    source = "/<*>"
    target = "/index.html"
    status = "404-200"
  }

  custom_rule {
    source = "</^[^.]+$|\\.(?!(css|gif|ico|jpg|js|png|txt|svg|woff|ttf|map|json)$)([^.]+$)/>"
    target = "/index.html"
    status = "200"
  }

  tags = var.tags
}

resource "aws_amplify_branch" "main" {
  app_id      = aws_amplify_app.frontend.id
  branch_name = var.branch_name
  
  framework = "Angular"
  stage     = "PRODUCTION"

  tags = var.tags
}
