module "demo_s3" {
  source = "../../modules/demo_s3"

  name_prefix  = var.name_prefix
  environment  = var.environment
  tags         = var.tags
}


