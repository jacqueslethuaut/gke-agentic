variable "project_id" {
  description = "ID du projet GCP"
  type        = string
}

variable "region" {
  description = "Région GCP"
  type        = string
}

variable "image" {
  description = "URI de l'image du conteneur pour Cloud Run"
  type        = string
}

variable "service_name" {
  description = "Nom du service Cloud Run"
  type        = string
}

variable "network" {
  description = "Nom du VPC existant pour le connecteur VPC"
  type        = string
}
