resource "dbtcloud_global_connection" "rheinsafe_snowflake_connection" {
  name = "Rheinsafe Snowflake"

  snowflake = {
    account   = var.snowflake_account
    database  = var.snowflake_prod_database
    warehouse = var.snowflake_service_compute
    role      = var.snowflake_role
  }
}