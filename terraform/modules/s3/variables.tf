variable "name_prefix" {
  description = "Name prefix for resources"
  type        = string
}

variable "ecs_task_role_arn" {
  description = "ARN of the ECS task role that needs full access to S3"
  type        = string
}

variable "tags" {
  description = "A map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}