terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    archive = {
      source  = "hashicorp/archive"
      version = "~> 2.4"
    }
  }
}

provider "aws" {
  region                      = "eu-central-1"
  access_key                  = "foobar"
  secret_key                  = "foobar"
  s3_use_path_style           = true
  skip_credentials_validation = true
  skip_requesting_account_id  = true
  endpoints {
    s3            = "http://localhost:4566"
    lambda        = "http://localhost:4566"
    dynamodb      = "http://localhost:4566"
    sns           = "http://localhost:4566"
    stepfunctions = "http://localhost:4566"
    iam           = "http://localhost:4566"
    logs          = "http://localhost:4566"
    cloudwatch    = "http://localhost:4566"
    events        = "http://localhost:4566"
    kms           = "http://localhost:4566"
    sts           = "http://localhost:4566"
  }
}
