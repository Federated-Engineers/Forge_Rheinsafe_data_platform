data "aws_ssm_parameter" "snowflake_account" {
  name            = var.snowflake_account_ssm_path
  with_decryption = true
}

data "aws_ssm_parameter" "snowflake_username" {
  name            = var.snowflake_username_ssm_path
  with_decryption = true
}

data "aws_ssm_parameter" "snowflake_password" {
  name            = var.snowflake_password_ssm_path
  with_decryption = true
}
