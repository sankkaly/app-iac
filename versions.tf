terraform {
  required_version = ">= 1.9"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # Your pipeline runs on GitHub Actions, so state must be remote
  backend "s3" {
    bucket       = "terraform-state-344367180490-ap-south-1-an"
    key          = "dev/eks/terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
  }
}

provider "aws" {
  region = "ap-south-1"
}