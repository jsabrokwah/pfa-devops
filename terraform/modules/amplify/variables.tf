variable "name_prefix" {
  description = "Name prefix for resources"
  type        = string
}

variable "backend_url" {
  description = "Backend API URL"
  type        = string
}

variable "tags" {
  description = "A map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}