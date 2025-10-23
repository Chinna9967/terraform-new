terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.17.0"
    }
  }

  backend "s3" {
    bucket = "672642514000-roboshop"
    key    = "foreach-demo"
    region = "us-east-1"
    dynamodb_table = "672642514000-roboshop-ddb-lock"
  }
}

provider "aws" {
  # Configuration options
  # we can give access key and securtiy key here but security issues arise
  region = "us-east-1"
}