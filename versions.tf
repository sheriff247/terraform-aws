terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-2"

  # Option 1: Using named profile from local AWS credentials file (~/.aws/credentials)
  # profile = "my-profile"

  # Option 2: Explicit access/secret key (not recommended for production)
  # access_key = "YOUR_ACCESS_KEY_ID"
  # secret_key = "YOUR_SECRET_ACCESS_KEY"

  # Option 3: Using environment variables (recommended)
  # Set AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY before running Terraform

  # Option 4: Using assume_role (recommended in enterprise setups)
  assume_role {
    role_arn     = "arn:aws:iam::859625224298:role/Terraform-Admin-User-Role"
    session_name = "TerraformSession"
  }
}