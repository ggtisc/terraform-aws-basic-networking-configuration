# Terraform AWS Provider Configuration

provider "aws" {
  profile = "aws-admin"
}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.27.0"
    }
  }
}