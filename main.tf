
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.14.0"
    }
  }
  backend "s3" {
    bucket = "teraform-infra-state-bucket-38438438"
    key    = "infra/terraform.tfstate"
    region = "ap-south-1"
  }
}

provider "aws" {
  region = "ap-south-1"
  profile = var.profile

}

# Module for App1
module "app1" {
  source = "./terraform-modules/app1"
  instance_type = var.instance_type
}