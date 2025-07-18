variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-west-1"
}

variable "aws_profile" {
  description = "AWS CLI profile"
  type        = string
  default     = "pfa-iac"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "pfa"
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
  default     = "10.0.0.0/16"
}

# Database variables
variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.micro"
}

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "personalfinance"
}

variable "db_username" {
  description = "Database username"
  type        = string
  default     = "pfauser"
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}


variable "container_port" {
  description = "Container port"
  type        = number
  default     = 8080
}

variable "ecs_desired_count" {
  description = "Desired number of ECS tasks"
  type        = number
  default     = 2
}

variable "ecs_cpu" {
  description = "CPU units for ECS task"
  type        = number
  default     = 512
}

variable "ecs_memory" {
  description = "Memory for ECS task"
  type        = number
  default     = 1024
}

# Management instance variables
variable "management_instance_type" {
  description = "EC2 instance type for management server"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "EC2 Key Pair name"
  type        = string
  default     = null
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
  default     = "900000"
}

variable "jwt_refresh_expiration" {
  description = "JWT refresh token expiration time"
  type        = string
  default     = "604800000"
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
  default     = "false"
}

variable "redis_host" {
  description = "Redis host"
  type        = string
  default     = "localhost"
}

variable "redis_port" {
  description = "Redis port"
  type        = string
  default     = "6379"
}

variable "frontend_url" {
  description = "Frontend URL"
  type        = string
  default     = "https://staging.d35k5dtnsdl17e.amplifyapp.com"
}