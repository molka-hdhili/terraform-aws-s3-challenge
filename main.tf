
terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "terraform-state-molka-2026-645397339840"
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
  bucket       = "terraform-demo-molka-645397339840-2026"
  key          = "challenge/hello.txt"
  content      = "Hello! My first Terraform deployment on AWS."
  content_type = "text/plain"
}
