resource "snowflake_database" "rheinsafe" {
  name = "RHEINSAFE_DB"
}

resource "snowflake_warehouse" "rheinsafe" {
  name           = "RHEINSAFE_WH"
  warehouse_size = "XSMALL"

  auto_suspend = 60
  auto_resume  = true
}

resource "snowflake_schema" "bronze" {
  database = snowflake_database.rheinsafe.name
  name     = "BRONZE"
}

resource "snowflake_schema" "silver" {
  database = snowflake_database.rheinsafe.name
  name     = "SILVER"
}

resource "snowflake_schema" "gold" {
  database = snowflake_database.rheinsafe.name
  name     = "GOLD"
}