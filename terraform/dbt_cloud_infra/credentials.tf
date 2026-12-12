resource "dbtcloud_snowflake_credential" "production_credentials" {
  project_id  = dbtcloud_project.rheinsafe_project.id
  auth_type   = "password"
  num_threads = var.num_threads

  user        = var.snowflake_username
  database    = var.snowflake_prod_database
  schema      = "GOLD"
  password_wo = var.snowflake_password
}

resource "dbtcloud_snowflake_credential" "slim_ci_credentials" {
  project_id  = dbtcloud_project.rheinsafe_project.id
  auth_type   = "password"
  num_threads = var.num_threads

  user        = var.snowflake_username
  database    = var.snowflake_prod_database
  schema      = "DBT_CI"
  password_wo = var.snowflake_password
}
