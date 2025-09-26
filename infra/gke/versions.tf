terraform {
  required_version = ">= 1.11"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.4"      # version stable actuelle (>=7.4.0)
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.38"     # version stable actuelle (>=2.38.0)
    }
  }
}