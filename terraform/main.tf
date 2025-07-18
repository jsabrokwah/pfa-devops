# Data sources
data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_caller_identity" "current" {}

# Local values
locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "terraform"
    Workspace   = terraform.workspace
  }

  name_prefix = "${var.project_name}-${var.environment}"
  azs         = slice(data.aws_availability_zones.available.names, 0, 2)
}

# VPC Module
module "vpc" {
  source = "./modules/vpc"

  name_prefix        = local.name_prefix
  vpc_cidr           = var.vpc_cidr
  availability_zones = local.azs

  tags = local.common_tags
}

# Security Groups Module
module "security_groups" {
  source = "./modules/security"

  name_prefix = local.name_prefix
  vpc_id      = module.vpc.vpc_id

  tags = local.common_tags
}

# RDS Module
module "rds" {
  source = "./modules/rds"

  name_prefix          = local.name_prefix
  vpc_id               = module.vpc.vpc_id
  private_subnet_ids   = module.vpc.private_subnet_ids
  db_security_group_id = module.security_groups.rds_security_group_id

  db_instance_class = var.db_instance_class
  db_name           = var.db_name
  db_username       = var.db_username
  db_password       = var.db_password

  tags = local.common_tags
}

# ECS Module
module "ecs" {
  source = "./modules/ecs"

  name_prefix           = local.name_prefix
  vpc_id                = module.vpc.vpc_id
  private_subnet_ids    = module.vpc.private_subnet_ids
  public_subnet_ids     = module.vpc.public_subnet_ids
  ecs_security_group_id = module.security_groups.ecs_security_group_id
  alb_security_group_id = module.security_groups.alb_security_group_id

  container_port = var.container_port
  desired_count  = var.ecs_desired_count
  cpu            = var.ecs_cpu
  memory         = var.ecs_memory

  db_host     = module.rds.db_endpoint
  db_name     = var.db_name
  db_username = var.db_username
  db_password = var.db_password
  s3_bucket   = module.s3.bucket_name

  # Application Environment Variables
  jwt_secret                  = var.jwt_secret
  jwt_access_expiration       = var.jwt_access_expiration
  jwt_refresh_expiration      = var.jwt_refresh_expiration
  google_user                 = var.google_user
  google_password             = var.google_password
  frontend_url                = var.frontend_url
  backend_url                 = var.backend_url
  spring_mail_test_connection = var.spring_mail_test_connection
  redis_host                  = var.redis_host
  redis_port                  = var.redis_port

  tags = local.common_tags
}

# S3 Module
module "s3" {
  source = "./modules/s3"

  name_prefix       = local.name_prefix
  ecs_task_role_arn = module.ecs.task_role_arn

  tags = local.common_tags
}

# Frontend Hosting Module
module "frontend" {
  source = "./modules/frontend"

  name_prefix = local.name_prefix

  tags = local.common_tags
}

# EC2 Management Module
module "management" {
  source = "./modules/management"

  name_prefix                  = local.name_prefix
  vpc_id                       = module.vpc.vpc_id
  public_subnet_id             = module.vpc.public_subnet_ids[0]
  management_security_group_id = module.security_groups.management_security_group_id

  instance_type = var.management_instance_type
  key_name      = var.key_name

  tags = local.common_tags
}

# CloudWatch Module
module "monitoring" {
  source = "./modules/monitoring"

  name_prefix = local.name_prefix

  ecs_cluster_name      = module.ecs.cluster_name
  ecs_service_name      = module.ecs.service_name
  rds_instance_id       = module.rds.db_instance_id
  alb_arn_suffix        = module.ecs.alb_arn_suffix
  target_group_arn_suffix = module.ecs.target_group_arn_suffix

  tags = local.common_tags
}

# Artifact Store S3 Module
module "artifact_store" {
  source = "./modules/artifact-store"

  name_prefix = local.name_prefix

  tags = local.common_tags
}