# S3 IoT Telemetry

resource "snowflake_table" "iot_telemetry" {
  database = snowflake_database.rheinsafe.name
  schema   = snowflake_schema.bronze.name
  name     = "RAW_IOT_TELEMETRY"

  column {
    name = "RAW_DATA"
    type = "VARIANT"
  }

  column {
    name = "SOURCE_FILE"
    type = "VARCHAR"
  }

  column {
    name = "LOADED_AT"
    type = "TIMESTAMP_NTZ"
  }
}


# Google Sheets - Manual Claims Adjustments (Sheet1)

resource "snowflake_table" "manual_claims_adjustments" {
  database = snowflake_database.rheinsafe.name
  schema   = snowflake_schema.bronze.name
  name     = "RAW_MANUAL_CLAIMS_ADJUSTMENTS"

  column {
    name = "ENTRY_ID"
    type = "VARCHAR"
  }

  column {
    name = "DATE"
    type = "DATE"
  }

  column {
    name = "POLICYHOLDER_ID"
    type = "VARCHAR"
  }

  column {
    name = "PROPERTY_ID"
    type = "VARCHAR"
  }

  column {
    name = "ACTIVITY_TYPE"
    type = "VARCHAR"
  }

  column {
    name = "AMOUNT_EUR"
    type = "NUMBER(12,2)"
  }

  column {
    name = "UNDERWRITER_INITIALS"
    type = "VARCHAR"
  }

  column {
    name = "BROKER_ID"
    type = "VARCHAR"
  }

  column {
    name = "INVOICE_REFERENCE"
    type = "VARCHAR"
  }

  column {
    name = "INVESTIGATION_NOTES"
    type = "VARCHAR"
  }
}


# Google Sheets - Broker Summaries (Broker_Summaries)

resource "snowflake_table" "brokers_summaries" {
  database = snowflake_database.rheinsafe.name
  schema   = snowflake_schema.bronze.name
  name     = "RAW_BROKERS_SUMMARIES"

  column {
    name = "CLAIM_FINANCIAL_ID"
    type = "VARCHAR"
  }

  column {
    name = "PROPERTY_ID"
    type = "VARCHAR"
  }

  column {
    name = "POLICYHOLDER_ID"
    type = "VARCHAR"
  }

  column {
    name = "TRANSACTION_TIMESTAMP"
    type = "TIMESTAMP_NTZ"
  }

  column {
    name = "SOURCE_SYSTEM"
    type = "VARCHAR"
  }

  column {
    name = "CLAIM_TYPE"
    type = "VARCHAR"
  }

  column {
    name = "INITIAL_CLAIMED_AMOUNT_EUR"
    type = "NUMBER(12,2)"
  }

  column {
    name = "FRAUD_WRITEOFF_AMOUNT_EUR"
    type = "NUMBER(12,2)"
  }

  column {
    name = "BROKER_COMMISSION_EUR"
    type = "NUMBER(12,2)"
  }

  column {
    name = "NET_PAYOUT_AMOUNT_EUR"
    type = "NUMBER(12,2)"
  }

  column {
    name = "NOTES"
    type = "VARCHAR"
  }
}


# PostgreSQL - Policyholders

resource "snowflake_table" "policyholders" {
  database = snowflake_database.rheinsafe.name
  schema   = snowflake_schema.bronze.name
  name     = "RAW_DIM_POLICYHOLDERS"

  column {
    name = "POLICYHOLDER_ID"
    type = "VARCHAR"
  }

  column {
    name = "REGISTRATION_DATE"
    type = "VARCHAR"
  }

  column {
    name = "CUSTOMER_TYPE"
    type = "VARCHAR"
  }

  column {
    name = "RISK_TIER"
    type = "VARCHAR"
  }

  column {
    name = "CITY"
    type = "VARCHAR"
  }

  column {
    name = "IS_ACTIVE"
    type = "BOOLEAN"
  }
}


# PostgreSQL - Insured Properties

resource "snowflake_table" "insured_properties" {
  database = snowflake_database.rheinsafe.name
  schema   = snowflake_schema.bronze.name
  name     = "RAW_DIM_INSURED_PROPERTIES"

  column {
    name = "PROPERTY_ID"
    type = "VARCHAR"
  }

  column {
    name = "POLICYHOLDER_ID"
    type = "VARCHAR"
  }

  column {
    name = "PROPERTY_TYPE"
    type = "VARCHAR"
  }

  column {
    name = "CONSTRUCTION_YEAR"
    type = "NUMBER(38,0)"
  }

  column {
    name = "INSTALLED_HARDWARE_BUNDLE"
    type = "VARCHAR"
  }

  column {
    name = "POLICY_START_DATE"
    type = "VARCHAR"
  }
}

