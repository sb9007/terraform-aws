variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "project" {
  description = "Project name for resource tagging"
  type        = string
}

variable "aws_region" {
  description = "AWS region (used for AZ selection)"
  type        = string
  default     = "ap-south-1"
}
