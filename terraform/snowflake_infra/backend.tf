terraform {
  backend "s3" {
    bucket = "federated-production-forge-data-engineers-rheinsafe-tfstate"
    key    = "production/rheinsafe/terraform.tfstate"
    region = "eu-central-1"

  }
}