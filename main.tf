terraform {
  required_version = ">= 1.7.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source   = "./modules/vpc"
  vpc_cidr = var.vpc_cidr
  project  = var.project_name
}

module "s3" {
  source  = "./modules/s3"
  project = var.project_name
}

module "iam" {
  source      = "./modules/iam"
  project     = var.project_name
  bucket_name = module.s3.bucket_name
}

module "ec2" {
  source               = "./modules/ec2"
  subnet_id            = module.vpc.public_subnet_id
  vpc_id               = module.vpc.vpc_id
  instance_type        = var.instance_type
  project              = var.project_name
  iam_instance_profile = module.iam.instance_profile_name
}
