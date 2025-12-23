variable "aws_region" {
  description = "AWS region for this environment."
  type        = string
}

variable "name_prefix" {
  description = "Org/project prefix used in naming."
  type        = string
}

variable "environment" {
  description = "Environment name."
  type        = string
  default     = "stage"
}

variable "tags" {
  description = "Default tags for all resources in this environment."
  type        = map(string)
  default = {
    ManagedBy = "Terraform"
  }
}


