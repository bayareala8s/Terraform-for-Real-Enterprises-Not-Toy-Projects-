variable "name" {
  description = "Logical name for the VPC (used in tags/names)."
  type        = string

  validation {
    condition     = length(var.name) >= 2 && length(var.name) <= 32
    error_message = "name must be 2-32 characters."
  }
}

variable "cidr_block" {
  description = "VPC CIDR block."
  type        = string
}

variable "az_count" {
  description = "How many AZs to span (2 or 3 recommended)."
  type        = number
  default     = 2

  validation {
    condition     = var.az_count >= 2 && var.az_count <= 3
    error_message = "az_count must be 2 or 3."
  }
}

variable "enable_nat_gateways" {
  description = "Whether to create NAT gateways for private subnet egress (costly)."
  type        = bool
  default     = false
}

variable "single_nat_gateway" {
  description = "If NAT is enabled, create a single shared NAT gateway (cheaper, less resilient)."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
  default     = {}
}


