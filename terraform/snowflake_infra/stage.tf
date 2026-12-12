resource "snowflake_stage_external_s3" "rheinsafe_telemetry" {
  name     = "RHEINSAFE_TELEMETRY_STAGE"
  database = snowflake_database.rheinsafe.name
  schema   = snowflake_schema.bronze.name

  url                 = "s3://rheinsafe-iot-telemetry-data-lake/telemetry/hazard_alerts/"
  storage_integration = snowflake_storage_integration_aws.rheinsafe_s3.name

  file_format {
    format_name = snowflake_file_format_json.rheinsafe_json.fully_qualified_name
  }
}