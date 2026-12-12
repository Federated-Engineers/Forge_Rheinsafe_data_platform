resource "snowflake_file_format_json" "rheinsafe_json" {
  name              = "RHEINSAFE_JSON_FORMAT"
  database          = snowflake_database.rheinsafe.name
  schema            = snowflake_schema.bronze.name
  compression       = "AUTO"
  strip_outer_array = false
}