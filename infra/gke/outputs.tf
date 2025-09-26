/*
output "agent_services" {
  description = "Liste des services exposés pour les agents"
  value       = [for s in kubernetes_service.agents : s.metadata[0].name]
}
*/