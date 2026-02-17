provider "google" {
  project                     = "<PROJECT_ID>"
  impersonate_service_account = "<SERVICE_ACCOUNT>@<PROJECT_ID>.iam.gserviceaccount.com"
}

terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 5.0"
    }
  }
}