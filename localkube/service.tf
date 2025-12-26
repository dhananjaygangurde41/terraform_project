resource "kubernetes_service" "app" {
  metadata {
    name = "flask-service"
  }

  spec {
    selector = {
      app = "flask"
    }

    port {
      port        = 80
      target_port = 9000
      node_port   = 30080
    }

    type = "NodePort"
  }
}
