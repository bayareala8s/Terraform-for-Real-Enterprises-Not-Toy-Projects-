module "vpc" {
  source = "../../modules/vpc"

  name       = var.name
  cidr_block = var.cidr_block

  az_count            = 2
  enable_nat_gateways = false
  single_nat_gateway  = true

  tags = var.tags
}

output "vpc_id" {
  value = module.vpc.vpc_id
}


