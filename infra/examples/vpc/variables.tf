variable "aws_region" {
  type        = string
  description = "AWS region."
  default     = "us-east-1"
}

variable "name" {
  type        = string
  description = "VPC logical name."
  default     = "example"
}

variable "cidr_block" {
  type        = string
  description = "VPC CIDR block."
  default     = "10.42.0.0/16"
}

variable "tags" {
  type        = map(string)
  description = "Tags."
  default = {
    ManagedBy = "Terraform"
    Purpose   = "module-03-example"
  }
}


