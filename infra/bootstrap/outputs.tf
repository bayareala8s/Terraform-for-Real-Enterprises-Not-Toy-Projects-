output "state_bucket_name" {
  description = "S3 bucket name for Terraform state."
  value       = aws_s3_bucket.tf_state.bucket
}

output "state_dynamodb_table_name" {
  description = "DynamoDB table name for Terraform state locking."
  value       = aws_dynamodb_table.tf_lock.name
}

output "state_kms_key_arn" {
  description = "KMS key ARN used for state bucket default encryption."
  value       = aws_kms_key.tf_state.arn
}


