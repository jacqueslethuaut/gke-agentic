provider "google" {
  project = var.project_id
  region  = var.region
}

# Connecteur VPC pour relier Cloud Run au VPC
resource "google_vpc_access_connector" "orchestrator_connector" {
  name    = "${var.service_name}-connector"
  region  = var.region
  network = var.network

  # Petite plage d'adresses interne dédiée au connecteur
  ip_cidr_range = "10.8.0.0/28"
}

# Déploiement du service Cloud Run
resource "google_cloud_run_service" "orchestrator" {
  name     = var.service_name
  location = var.region

  template {
    spec {
      containers {
        image = var.image
        ports {
          container_port = 8080
        }
      }
      vpc_access {
        connector = google_vpc_access_connector.orchestrator_connector.name
        egress    = "ALL_TRAFFIC"
      }
    }
  }

  traffic {
    percent         = 100
    latest_revision = true
  }
}

# Autoriser les appels publics (au besoin)
resource "google_cloud_run_service_iam_member" "invoker" {
  location = google_cloud_run_service.orchestrator.location
  service  = google_cloud_run_service.orchestrator.name
  role     = "roles/run.invoker"
  member   = "allUsers"
}
