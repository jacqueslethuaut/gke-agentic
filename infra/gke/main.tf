provider "google" {
  project = var.project_id
  region  = var.region
  credentials = file("~/.gcp/terraform-key.json")
}

data "google_client_config" "default" {}

resource "google_container_cluster" "agentic" {
  name                     = "agentic-cluster"
  location                 = "europe-west4-b"   # zone spécifique au lieu de la région entière
  remove_default_node_pool = true
  initial_node_count       = 1

  # Utilise le VPC et le sous-réseau existants
  network    = var.network
  subnetwork = var.subnet
}

resource "google_container_node_pool" "nodes" {
  name       = "agentic-pool"
  location   = var.region
  cluster    = google_container_cluster.agentic.name
  node_count = 1

  node_config {
    machine_type = "e2-medium"  # 2 vCPU, 4 Go RAM au lieu de 4 vCPU
    disk_size_gb = 30           # Disque plus petit (30 Go par nœud)
    oauth_scopes = ["https://www.googleapis.com/auth/cloud-platform"]
  }
}

/*
provider "kubernetes" {
  host                   = "https://${google_container_cluster.agentic.endpoint}"
  token                  = data.google_client_config.default.access_token
  cluster_ca_certificate = base64decode(
    google_container_cluster.agentic.master_auth[0].cluster_ca_certificate
  )
}
*/

provider "kubernetes" {
  config_path = pathexpand("~/.kube/config")
  # config_context = "gke_agentic-infra_europe-west4_agentic-cluster"  # facultatif
}

resource "kubernetes_namespace" "agentic" {
  metadata {
    name = "agentic"
  }
}

# Déploiement des agents
/*
resource "kubernetes_deployment" "agents" {
  for_each = { for agent in var.agents : agent.name => agent }

  metadata {
    name      = each.value.name
    namespace = kubernetes_namespace.agentic.metadata[0].name
  }

  spec {
    replicas = 1
    selector {
      match_labels = {
        app = each.value.name
      }
    }
    template {
      metadata {
        labels = {
          app = each.value.name
        }
      }
      spec {
        container {
          name  = each.value.name
          image = each.value.image
          port {
            container_port = each.value.port
          }
        }
      }
    }
  }
}

resource "kubernetes_service" "agents" {
  for_each = { for agent in var.agents : agent.name => agent }

  metadata {
    name      = "${each.value.name}-svc"
    namespace = kubernetes_namespace.agentic.metadata[0].name
  }

  spec {
    selector = {
      app = each.value.name
    }
    port {
      port        = each.value.port
      target_port = each.value.port
    }
    type = "ClusterIP"
  }
}
*/

locals {
  agents = yamldecode(file("${path.module}/agents.yaml"))
}

resource "kubernetes_manifest" "agents" {
  for_each = {
    for item in local.agents :
    item["metadata"]["name"] => item
  }
  manifest = each.value
}
