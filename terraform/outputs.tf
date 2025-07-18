# VPC Outputs
output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}

output "vpc_cidr_block" {
  description = "CIDR block of the VPC"
  value       = module.vpc.vpc_cidr_block
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs of the private subnets"
  value       = module.vpc.private_subnet_ids
}

# Load Balancer Outputs
output "alb_dns_name" {
  description = "DNS name of the load balancer"
  value       = module.ecs.alb_dns_name
}

output "alb_zone_id" {
  description = "Zone ID of the load balancer"
  value       = module.ecs.alb_zone_id
}

output "alb_arn" {
  description = "ARN of the load balancer"
  value       = module.ecs.alb_arn
}

# ECS Outputs
output "ecs_cluster_name" {
  description = "Name of the ECS cluster"
  value       = module.ecs.cluster_name
}

output "ecs_cluster_arn" {
  description = "ARN of the ECS cluster"
  value       = module.ecs.cluster_arn
}

output "ecs_service_name" {
  description = "Name of the ECS service"
  value       = module.ecs.service_name
}

output "ecs_service_arn" {
  description = "ARN of the ECS service"
  value       = module.ecs.service_arn
}

output "ecs_task_definition_arn" {
  description = "ARN of the ECS task definition"
  value       = module.ecs.task_definition_arn
}

output "ecr_repository_url" {
  description = "URL of the ECR repository"
  value       = module.ecs.ecr_repository_url
}

# Database Outputs
output "db_endpoint" {
  description = "RDS instance endpoint"
  value       = module.rds.db_endpoint
}

output "db_port" {
  description = "RDS instance port"
  value       = module.rds.db_port
}

output "db_instance_id" {
  description = "RDS instance ID"
  value       = module.rds.db_instance_id
}

# S3 Outputs
output "s3_bucket_name" {
  description = "Name of the S3 bucket"
  value       = module.s3.bucket_name
}

output "s3_bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = module.s3.bucket_arn
}

output "s3_bucket_domain_name" {
  description = "Domain name of the S3 bucket"
  value       = module.s3.bucket_domain_name
}

output "s3_user_access_key" {
  description = "Access key for S3 user"
  value       = module.ecs.s3_user_access_key
  sensitive   = true
}

output "s3_user_secret_key" {
  description = "Secret key for S3 user"
  value       = module.ecs.s3_user_secret_key
  sensitive   = true
}

# Management Instance Outputs
output "management_instance_id" {
  description = "ID of the management EC2 instance"
  value       = module.management.instance_id
}

output "management_private_ip" {
  description = "Private IP of the management instance"
  value       = module.management.private_ip
}

# Security Group Outputs
output "alb_security_group_id" {
  description = "ID of the ALB security group"
  value       = module.security_groups.alb_security_group_id
}

output "ecs_security_group_id" {
  description = "ID of the ECS security group"
  value       = module.security_groups.ecs_security_group_id
}

output "rds_security_group_id" {
  description = "ID of the RDS security group"
  value       = module.security_groups.rds_security_group_id
}

# IAM Outputs
output "ecs_task_role_arn" {
  description = "ARN of the ECS task role"
  value       = module.ecs.task_role_arn
}

output "ecs_execution_role_arn" {
  description = "ARN of the ECS execution role"
  value       = module.ecs.execution_role_arn
}

output "aws_region" {
  description = "AWS region"
  value       = var.aws_region
}

# Frontend Hosting Outputs
output "frontend_s3_bucket_name" {
  description = "Name of the frontend S3 bucket"
  value       = module.frontend.s3_bucket_name
}

output "frontend_cloudfront_distribution_id" {
  description = "ID of the CloudFront distribution"
  value       = module.frontend.cloudfront_distribution_id
}

output "frontend_cloudfront_domain_name" {
  description = "Domain name of the CloudFront distribution"
  value       = module.frontend.cloudfront_domain_name
}

output "frontend_website_url" {
  description = "URL of the frontend website"
  value       = var.frontend_url
}

# Artifact Store Outputs
output "artifact_store_bucket_name" {
  description = "Name of the artifact store S3 bucket"
  value       = module.artifact_store.bucket_name
}

output "artifact_store_bucket_arn" {
  description = "ARN of the artifact store S3 bucket"
  value       = module.artifact_store.bucket_arn
}

output "artifact_store_bucket_domain_name" {
  description = "Domain name of the artifact store S3 bucket"
  value       = module.artifact_store.bucket_domain_name
}

# CloudWatch Logs Outputs for Grafana Integration
output "ecs_cloudwatch_log_group_name" {
  description = "Name of the CloudWatch Log Group for ECS logs"
  value       = module.ecs.cloudwatch_log_group_name
}

output "ecs_cloudwatch_log_group_arn" {
  description = "ARN of the CloudWatch Log Group for ECS logs"
  value       = module.ecs.cloudwatch_log_group_arn
}