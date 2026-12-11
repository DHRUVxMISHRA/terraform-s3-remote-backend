terraform {

//s3 backend configration
      backend "s3" {
    bucket = "tf-s3-backend-test7"
    key    = "dev/terraform.tfstate" 
    region = "us-east-1"
    encrypt = true
    use_lockfile = true
  }

  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  # Configuration options
    region = "us-east-1"
}

#create s3 bucket
resource "aws_s3_bucket" "tf_test_bucket" {
  bucket = "my-tf-project-test-bucket"

  tags = {
    Name        = "My bucket 2.0"
    Environment = "Dev"
  }
}