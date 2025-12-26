terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = ">= 2.0.0"
    }
  }
  required_version = ">= 1.3.0"
}

provider "docker" {
  # For local Docker on Linux this is fine (default).
  # To use a remote Docker daemon, set host = "tcp://1.2.3.4:2375" and handle TLS.
  host = "unix:///var/run/docker.sock"
}

# Build a local image from ./app
resource "docker_image" "app" {
  name = "myapp:latest"

  build {
    context    = "${path.module}/app"
    dockerfile = "Dockerfile"
    # optional: args = { FOO = "bar" }
  }
}

# Create a Docker network
resource "docker_network" "backend" {
  name = "tf-backend-network"
}

# Create a Docker volume
resource "docker_volume" "data" {
  name = "tf-data-volume"
}

# Run the container using the built image
resource "docker_container" "app" {
  name  = "tf-myapp"
  image = docker_image.app.image_id   # reference the image id returned from build
  restart = "unless-stopped"

  ports {
    internal = 80
    external = 8080
  }

  env = [
    "ENVIRONMENT=dev",
  ]

  networks_advanced {
    name = docker_network.backend.name
  }

  volumes {
    volume_name    = docker_volume.data.name
    container_path = "/data"
  }

  # Optional: set healthcheck command if your container supports it
  # healthcheck {
  #   test     = ["CMD-SHELL", "curl -f http://localhost/ || exit 1"]
  #   interval = "30s"
  #   timeout  = "10s"
  #   retries  = 3
  # }
}
