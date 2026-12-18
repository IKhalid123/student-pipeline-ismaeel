terraform {
  required_version = ">= 1.10"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket       = "student-pipeline-tfstate-ismaeel"
    key          = "student-pipeline/terraform.tfstate"
    region       = "eu-west-2"
    profile      = "ismaeel_sso_session"
    use_lockfile = true
    encrypt      = true
  }
}

provider "aws" {
  region  = var.region
  profile = var.sso_profile
}