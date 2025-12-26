terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_network" "app_net" {
  name = "app_network"
}

resource "docker_image" "flask_app" {
  name = "nginx:latest"
}

resource "docker_container" "flask" {
  name  = "flask_app"
  image = "docker.io/djay1720/sdate"
  ports {
    internal = 80
    external = 8080
  }
  networks_advanced {
    name = docker_network.app_net.name
  }
}
