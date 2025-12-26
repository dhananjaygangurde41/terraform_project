resource "kubernetes_deployment" "app" {
  metadata {
    name = "flask-app"
    labels = {
      app = "flask"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "flask"
      }
    }

    template {
      metadata {
        labels = {
          app = "flask"
        }
      }

      spec {
        container {
          name  = "flask"
          image = "docker.io/djay1720/sdate"

          port {
            container_port = 9000
          }
        }
      }
    }
  }
}
