variable "aws_region" {
  description = "AWS region to create backend resources in."
  type        = string
}

variable "name_prefix" {
  description = "Naming prefix for backend resources (e.g. company-platform, acme-terraform)."
  type        = string
}

variable "force_destroy_state_bucket" {
  description = "Whether to allow destroying the state bucket (dangerous; keep false for real environments)."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags applied to all resources via provider default_tags."
  type        = map(string)
  default = {
    ManagedBy = "Terraform"
  }
}


