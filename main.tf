
terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "terraform-state-maram-2026"
    key          = "terraform/challenge/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_object" "demo" {
  bucket       = "terraform-demo-maram-2026"
  key          = "challenge/hello.txt"
  content      = "Hello! My first Terraform deployment on AWS."
  content_type = "text/plain"
}
