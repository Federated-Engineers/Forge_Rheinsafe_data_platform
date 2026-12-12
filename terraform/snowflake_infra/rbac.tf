# Account roles

resource "snowflake_account_role" "airflow" {
  name = "RHEINSAFE_AIRFLOW_ROLE"
}

resource "snowflake_account_role" "dbt" {
  name = "RHEINSAFE_DBT_ROLE"
}

resource "snowflake_account_role" "analyst" {
  name = "RHEINSAFE_ANALYST_ROLE"
}


# Warehouse access

resource "snowflake_grant_privileges_to_account_role" "airflow_warehouse" {
  account_role_name = snowflake_account_role.airflow.name
  privileges        = ["USAGE"]

  on_account_object {
    object_type = "WAREHOUSE"
    object_name = snowflake_warehouse.rheinsafe.name
  }
}

resource "snowflake_grant_privileges_to_account_role" "dbt_warehouse" {
  account_role_name = snowflake_account_role.dbt.name
  privileges        = ["USAGE"]

  on_account_object {
    object_type = "WAREHOUSE"
    object_name = snowflake_warehouse.rheinsafe.name
  }
}

resource "snowflake_grant_privileges_to_account_role" "analyst_warehouse" {
  account_role_name = snowflake_account_role.analyst.name
  privileges        = ["USAGE"]

  on_account_object {
    object_type = "WAREHOUSE"
    object_name = snowflake_warehouse.rheinsafe.name
  }
}


# Database access

resource "snowflake_grant_privileges_to_account_role" "airflow_database" {
  account_role_name = snowflake_account_role.airflow.name
  privileges        = ["USAGE"]

  on_account_object {
    object_type = "DATABASE"
    object_name = snowflake_database.rheinsafe.name
  }
}

resource "snowflake_grant_privileges_to_account_role" "dbt_database" {
  account_role_name = snowflake_account_role.dbt.name
  privileges        = ["USAGE"]

  on_account_object {
    object_type = "DATABASE"
    object_name = snowflake_database.rheinsafe.name
  }
}

resource "snowflake_grant_privileges_to_account_role" "analyst_database" {
  account_role_name = snowflake_account_role.analyst.name
  privileges        = ["USAGE"]

  on_account_object {
    object_type = "DATABASE"
    object_name = snowflake_database.rheinsafe.name
  }
}


# Airflow - Bronze schema access

resource "snowflake_grant_privileges_to_account_role" "airflow_bronze_schema" {
  account_role_name = snowflake_account_role.airflow.name
  privileges        = ["USAGE"]

  on_schema {
    schema_name = snowflake_schema.bronze.fully_qualified_name
  }
}

resource "snowflake_grant_privileges_to_account_role" "airflow_bronze_tables" {
  account_role_name = snowflake_account_role.airflow.name
  privileges        = ["INSERT", "DELETE"]

  on_schema_object {
    all {
      object_type_plural = "TABLES"
      in_schema          = snowflake_schema.bronze.fully_qualified_name
    }
  }
}

resource "snowflake_grant_privileges_to_account_role" "airflow_future_bronze_tables" {
  account_role_name = snowflake_account_role.airflow.name
  privileges        = ["INSERT", "DELETE"]

  on_schema_object {
    future {
      object_type_plural = "TABLES"
      in_schema          = snowflake_schema.bronze.fully_qualified_name
    }
  }
}


# Airflow - S3 stage, JSON format and storage integration

resource "snowflake_grant_privileges_to_account_role" "airflow_stage" {
  account_role_name = snowflake_account_role.airflow.name
  privileges        = ["USAGE"]

  on_schema_object {
    object_type = "STAGE"
    object_name = snowflake_stage_external_s3.rheinsafe_telemetry.fully_qualified_name
  }
}

resource "snowflake_grant_privileges_to_account_role" "airflow_file_format" {
  account_role_name = snowflake_account_role.airflow.name
  privileges        = ["USAGE"]

  on_schema_object {
    object_type = "FILE FORMAT"
    object_name = snowflake_file_format_json.rheinsafe_json.fully_qualified_name
  }
}

resource "snowflake_grant_privileges_to_account_role" "airflow_storage_integration" {
  account_role_name = snowflake_account_role.airflow.name
  privileges        = ["USAGE"]

  on_account_object {
    object_type = "INTEGRATION"
    object_name = snowflake_storage_integration_aws.rheinsafe_s3.name
  }
}


# dbt - Bronze read access

resource "snowflake_grant_privileges_to_account_role" "dbt_bronze_schema" {
  account_role_name = snowflake_account_role.dbt.name
  privileges        = ["USAGE"]

  on_schema {
    schema_name = snowflake_schema.bronze.fully_qualified_name
  }
}

resource "snowflake_grant_privileges_to_account_role" "dbt_bronze_tables" {
  account_role_name = snowflake_account_role.dbt.name
  privileges        = ["SELECT"]

  on_schema_object {
    all {
      object_type_plural = "TABLES"
      in_schema          = snowflake_schema.bronze.fully_qualified_name
    }
  }
}

resource "snowflake_grant_privileges_to_account_role" "dbt_future_bronze_tables" {
  account_role_name = snowflake_account_role.dbt.name
  privileges        = ["SELECT"]

  on_schema_object {
    future {
      object_type_plural = "TABLES"
      in_schema          = snowflake_schema.bronze.fully_qualified_name
    }
  }
}


# dbt - Silver and Gold transformation access

resource "snowflake_grant_privileges_to_account_role" "dbt_silver_schema" {
  account_role_name = snowflake_account_role.dbt.name
  privileges        = ["USAGE", "CREATE TABLE", "CREATE VIEW"]

  on_schema {
    schema_name = snowflake_schema.silver.fully_qualified_name
  }
}

resource "snowflake_grant_privileges_to_account_role" "dbt_gold_schema" {
  account_role_name = snowflake_account_role.dbt.name
  privileges        = ["USAGE", "CREATE TABLE", "CREATE VIEW"]

  on_schema {
    schema_name = snowflake_schema.gold.fully_qualified_name
  }
}


# Analyst - Gold read access

resource "snowflake_grant_privileges_to_account_role" "analyst_gold_schema" {
  account_role_name = snowflake_account_role.analyst.name
  privileges        = ["USAGE"]

  on_schema {
    schema_name = snowflake_schema.gold.fully_qualified_name
  }
}

resource "snowflake_grant_privileges_to_account_role" "analyst_gold_tables" {
  account_role_name = snowflake_account_role.analyst.name
  privileges        = ["SELECT"]

  on_schema_object {
    all {
      object_type_plural = "TABLES"
      in_schema          = snowflake_schema.gold.fully_qualified_name
    }
  }
}

resource "snowflake_grant_privileges_to_account_role" "analyst_future_gold_tables" {
  account_role_name = snowflake_account_role.analyst.name
  privileges        = ["SELECT"]

  on_schema_object {
    future {
      object_type_plural = "TABLES"
      in_schema          = snowflake_schema.gold.fully_qualified_name
    }
  }
}

