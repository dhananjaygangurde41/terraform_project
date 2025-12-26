output "container_name" {
  value = docker_container.flask_app.name
}

output "container_image" {
  value = docker_container.flask_app.image
}

output "app_url" {
  value = "http://localhost:${var.app_port}"
}

