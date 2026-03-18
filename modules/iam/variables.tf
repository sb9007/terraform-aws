variable "project" {
  description = "Project name for resource naming and tagging"
  type        = string
}

variable "bucket_name" {
  description = "Name of the S3 bucket EC2 should have access to"
  type        = string
}
