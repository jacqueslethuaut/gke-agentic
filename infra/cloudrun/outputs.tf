output "service_url" {
  description = "URL publique du service Cloud Run"
  value       = google_cloud_run_service.orchestrator.status[0].url
}

output "vpc_connector_name" {
  description = "Nom du connecteur VPC utilisé par Cloud Run"
  value       = google_vpc_access_connector.orchestrator_connector.name
}
