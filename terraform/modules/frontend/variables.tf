variable "name_prefix" {
  description = "Name prefix for resources"
  type        = string
}

variable "tags" {
  description = "A map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}

variable "static_assets_bucket_domain_name" {
  description = "Domain name of the static assets S3 bucket"
  type        = string
}