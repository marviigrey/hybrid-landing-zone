terraform {
  backend "s3" {
    bucket       = "hybrid-tfstate-bucket"
    key          = "hybrid-landing-zone/aws.tfstate"
    region       = "us-west-2"
    use_lockfile = true
    encrypt      = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

