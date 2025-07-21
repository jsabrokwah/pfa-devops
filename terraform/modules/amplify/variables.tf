variable "name_prefix" {
  description = "Name prefix for resources"
  type        = string
}

variable "backend_url" {
  description = "Backend API URL"
  type        = string
}

variable "github_access_token" {
  description = "GitHub personal access token for repository access"
  type        = string
  sensitive   = true
}

variable "branch_name" {
  description = "Github branch name for amplify repository"
  type        = string
}

variable "tags" {
  description = "A map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}