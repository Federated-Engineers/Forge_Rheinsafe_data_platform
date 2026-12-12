resource "snowflake_storage_integration_aws" "rheinsafe_s3" {
  name    = "RHEINSAFE_S3_INTEGRATION"
  enabled = true

  storage_provider     = "S3"
  storage_aws_role_arn = aws_iam_role.rheinsafe_snowflake_s3.arn

  storage_allowed_locations = [
    "s3://rheinsafe-iot-telemetry-data-lake/telemetry/hazard_alerts/"
  ]
}