terraform {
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
  bucket = "my-tf-test-baiv-bucket-101"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}