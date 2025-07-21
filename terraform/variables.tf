variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "aws_profile" {
  description = "AWS CLI profile"
  type        = string
}

variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
}

# Database variables
variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
}

variable "db_name" {
  description = "Database name"
  type        = string
}

variable "db_username" {
  description = "Database username"
  type        = string
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}


variable "container_port" {
  description = "Container port"
  type        = number
}

variable "ecs_desired_count" {
  description = "Desired number of ECS tasks"
  type        = number
}

variable "ecs_cpu" {
  description = "CPU units for ECS task"
  type        = number
}

variable "ecs_memory" {
  description = "Memory for ECS task"
  type        = number
}

# Management instance variables
variable "management_instance_type" {
  description = "EC2 instance type for management server"
  type        = string
}

variable "key_name" {
  description = "EC2 Key Pair name"
  type        = string
}

# Application Environment Variables
variable "jwt_secret" {
  description = "JWT secret key"
  type        = string
  sensitive   = true
}

variable "jwt_access_expiration" {
  description = "JWT access token expiration time"
  type        = string
}

variable "jwt_refresh_expiration" {
  description = "JWT refresh token expiration time"
  type        = string
}

variable "google_user" {
  description = "Google user email"
  type        = string
}

variable "google_password" {
  description = "Google app password"
  type        = string
  sensitive   = true
}

variable "spring_mail_test_connection" {
  description = "Spring mail test connection"
  type        = string
}

variable "redis_host" {
  description = "Redis host"
  type        = string
}

variable "redis_port" {
  description = "Redis port"
  type        = string
}

variable "frontend_url" {
  description = "Frontend URL"
  type        = string
}

variable "backend_url" {
  description = "Backend URL"
  type        = string
}

variable "github_access_token" {
  description = "GitHub personal access token for Amplify repository access"
  type        = string
  sensitive   = true
}

variable "branch_name" {
  description = "Github branch name for amplify repository"
  type        = string
}
