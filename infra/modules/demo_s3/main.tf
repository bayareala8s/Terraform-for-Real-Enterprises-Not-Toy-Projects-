resource "aws_s3_bucket" "demo" {
  // Avoid global name collisions without relying on random providers.
  bucket_prefix = "${var.name_prefix}-${var.environment}-demo-"

  tags = merge(var.tags, {
    Name        = "${var.name_prefix}-${var.environment}-demo"
    Environment = var.environment
    Purpose     = "module-01-learning"
  })
}

resource "aws_s3_bucket_public_access_block" "demo" {
  bucket                  = aws_s3_bucket.demo.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}


