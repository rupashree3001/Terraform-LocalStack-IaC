
output "s3_bucket_name" {
  description = "Name of the created S3 bucket"
  value       = aws_s3_bucket.storage.bucket
}

output "s3_bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = aws_s3_bucket.storage.arn
}

output "s3_versioning_status" {
  description = "S3 bucket versioning status"
  value       = aws_s3_bucket_versioning.versioning.versioning_configuration[0].status
}

output "dynamodb_table_name" {
  description = "Name of the DynamoDB table"
  value       = aws_dynamodb_table.metadata.name
}

output "dynamodb_table_arn" {
  description = "ARN of the DynamoDB table"
  value       = aws_dynamodb_table.metadata.arn
}

output "localstack_endpoint" {
  description = "Local AWS service endpoint"
  value       = "http://localhost:4567"
}
