variable "subnet_id" {
  description = "ID of the subnet to launch the EC2 instance in"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC for the security group"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "project" {
  description = "Project name for resource tagging"
  type        = string
}

variable "iam_instance_profile" {
  description = "Name of the IAM instance profile to attach to EC2"
  type        = string
}
