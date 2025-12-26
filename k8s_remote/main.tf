terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">= 2.32.0"
    }
  }
  required_version = ">= 1.3.0"
}

provider "kubernetes" {
  config_path = var.kubeconfig_path
}

# Namespace for our app
resource "kubernetes_namespace" "app" {
  metadata {
    name = var.namespace
  }
}

# Deployment for your Docker image
resource "kubernetes_deployment" "flask_app" {
  metadata {
    name      = "flask-app"
    namespace = kubernetes_namespace.app.metadata[0].name
    labels = {
      app = "flask-app"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "flask-app"
      }
    }

    template {
      metadata {
        labels = {
          app = "flask-app"
        }
      }

      spec {
        container {
          name  = "flask-container"
          image = "djay1720/sdate:latest"

          port {
            container_port = 9000
          }

          resources {
            limits = {
              cpu    = "200m"
              memory = "128Mi"
            }
            requests = {
              cpu    = "100m"
              memory = "64Mi"
            }
          }
        }
      }
    }
  }
}

# Service to expose the app
resource "kubernetes_service" "flask_service" {
  metadata {
    name      = "flask-service"
    namespace = kubernetes_namespace.app.metadata[0].name
  }

  spec {
    selector = {
      app = kubernetes_deployment.flask_app.spec[0].template[0].metadata[0].labels.app
    }

    port {
      port        = 9000
      target_port = 9000
      node_port   = 30001
    }

    type = "NodePort"
  }
}
      
