terraform {
  required_providers {
    aws = { } 
    github = {
      source  = "integrations/github" 
    }
  }
  backend "s3" {
    bucket         = "ludek-terraform-states-buckets"
    key            = "terraform_s3_backend/terraform.tfstate"
    region         = "eu-west-1"
    dynamodb_table = "terraform-locks"
   }                                                                                                                                                                                                                                                                                                                        
}


provider "aws" {
}

provider "github" {
 token = var.github_token
}

