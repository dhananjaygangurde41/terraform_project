output "namespace" {
  value = kubernetes_namespace.app.metadata[0].name
}

output "service_url" {
  value = "http://<NodeIP>:30001"
}
