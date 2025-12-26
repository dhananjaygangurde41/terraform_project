terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = ">= 3.0.2"
    }
  }
}

provider "docker" {
  host = "tcp://192.168.1.10:2375"
}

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
    internal = 9000
    external = 9001
  }
  networks_advanced {
    name = docker_network.app_net.name
  }
}
