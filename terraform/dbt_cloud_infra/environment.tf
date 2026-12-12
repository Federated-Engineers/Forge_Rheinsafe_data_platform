
resource "dbtcloud_environment" "prod" {
  name            = "Production"
  project_id      = dbtcloud_project.rheinsafe_project.id
  type            = "deployment"
  deployment_type = "production"

  connection_id = dbtcloud_global_connection.rheinsafe_snowflake_connection.id
  credential_id = dbtcloud_snowflake_credential.production_credentials.credential_id

  dbt_version = var.dbt_version
}

resource "dbtcloud_environment" "slim_ci" {
  name            = "Slim CI"
  project_id      = dbtcloud_project.rheinsafe_project.id
  type            = "deployment"
  deployment_type = "staging"

  connection_id = dbtcloud_global_connection.rheinsafe_snowflake_connection.id
  credential_id = dbtcloud_snowflake_credential.slim_ci_credentials.credential_id

  dbt_version = var.dbt_version
}