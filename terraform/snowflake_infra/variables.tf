variable "aws_region" {
  description = "AWS region for RheinSafe infrastructure"
  type        = string
  default     = "eu-central-1"
}

variable "snowflake_account_ssm_path" {
  type    = string
  default = "/forge/rheinsafe/prod/snowflake/account"
}

variable "snowflake_username_ssm_path" {
  type    = string
  default = "/forge/rheinsafe/prod/snowflake/username"
}

variable "snowflake_password_ssm_path" {
  type    = string
  default = "/forge/rheinsafe/prod/snowflake/password"
}