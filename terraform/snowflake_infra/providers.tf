terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }

    snowflake = {
      source  = "snowflakedb/snowflake"
      version = "~> 2.23.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

provider "snowflake" {
  account  = data.aws_ssm_parameter.snowflake_account.value
  user     = data.aws_ssm_parameter.snowflake_username.value
  password = data.aws_ssm_parameter.snowflake_password.value
}