terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.17.0"
    }
  }
}

provider "aws" {
  # Configuration options
  # we can give access key and securtiy key here but security issues arise
  region = "us-east-1"
}