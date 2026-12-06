# Terraform AWS S3 Challenge

## Objective
Deploy an AWS resource using Terraform and configure a remote S3 backend for Terraform state.

## Technologies
- Terraform
- AWS
- Amazon S3
- AWS CLI

## AWS Configuration
- Region: us-east-1
- Remote state bucket: terraform-state-molka-2026-645397339840
- State key: terraform/challenge/terraform.tfstate
- Deployment bucket: terraform-demo-molka-645397339840-2026
- Deployed object: challenge/hello.txt

## Terraform Commands
- terraform init
- terraform plan
- terraform apply
- terraform state list

## Verification
aws s3api head-object --bucket terraform-demo-molka-645397339840-2026 --key challenge/hello.txt
