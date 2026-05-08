terraform {

  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = ">= 4.16"
    }
  }

  required_version = ">= 1.14"

  backend "s3" {
    assume_role  = {
      role_arn = ""
    }
    bucket       = ""
    encrypt      = true
    key          = ""
    region       = ""
    use_lockfile = true
  }
}

provider "aws" {
  region = var.aws_region
}
