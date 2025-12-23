variable "name_prefix" {
  description = "Org/project prefix used in bucket naming."
  type        = string
}

variable "environment" {
  description = "Environment name (dev|stage|prod)."
  type        = string
}

variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
  default     = {}
}


