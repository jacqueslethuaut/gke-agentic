variable "project_id" {
  description = "ID du projet GCP"
  type        = string
}

variable "region" {
  description = "Région GCP (ex: europe-west1)"
  type        = string
}

variable "network" {
  description = "Nom du VPC existant"
  type        = string
}

variable "subnet" {
  description = "Nom du sous-réseau dans le VPC"
  type        = string
}

variable "agents" {
  description = "Liste des agents à déployer"
  type = list(object({
    name  = string
    image = string
    port  = number
  }))
}