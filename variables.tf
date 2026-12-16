
variable "aws_region" {
  description = "AWS region for local emulation"
  type        = string
  default     = "us-east-1"
}

variable "bucket_name" {
  description = "Name of the S3 storage bucket"
  type        = string
  default     = "terraform-cloud-storage"
}

variable "table_name" {
  description = "Name of the DynamoDB metadata table"
  type        = string
  default     = "TerraformFileMetadata"
}
