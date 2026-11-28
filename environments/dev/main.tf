
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region  = "ap-south-1"
  profile = "terraform-lab"
}


module "vpc" {
  source = "../../modules/vpc"

  project_name       = "terraform-lab"
  environment        = "dev"
  vpc_cidr           = "10.0.0.0/16"
  public_subnet_cidr = "10.0.1.0/24"
  availability_zone  = "ap-south-1a"
}

module "security_group" {
  source = "../../modules/security-group"

  project_name     = "terraform-lab"
  environment      = "dev"
  vpc_id           = module.vpc.vpc_id
  ssh_allowed_cidr = "103.187.36.76/32"
}