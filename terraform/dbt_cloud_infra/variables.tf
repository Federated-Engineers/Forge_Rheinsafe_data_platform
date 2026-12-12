variable "dbt_cloud_account_id" {
  type      = number
  sensitive = true
}

variable "dbt_cloud_host_url" {
  type      = string
  sensitive = true
}

variable "snowflake_prod_database" {
  type    = string
  default = "RHEINSAFE_DB"
}

variable "snowflake_service_compute" {
  type    = string
  default = "RHEINSAFE_WH"
}

variable "snowflake_role" {
  type    = string
  default = "RHEINSAFE_DBT_ROLE"
}

variable "num_threads" {
  type    = number
  default = 4
}

variable "dbt_version" {
  type    = string
  default = "latest"
}


variable "dbt_cloud_token" {
  type      = string
  sensitive = true
}

variable "snowflake_account" {
  type      = string
  sensitive = true
}

variable "snowflake_username" {
  type      = string
  sensitive = true
}

variable "snowflake_password" {
  type      = string
  sensitive = true
}