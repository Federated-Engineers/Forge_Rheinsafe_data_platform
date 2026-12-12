terraform {
  required_providers {
    dbtcloud = {
      source = "dbt-labs/dbtcloud"
    }
  }
}

provider "dbtcloud" {
  account_id = var.dbt_cloud_account_id
  host_url   = var.dbt_cloud_host_url
  token      = var.dbt_cloud_token
}
