variable "docker_host" {
  description = "Docker daemon host (use default for local Docker)"
  type        = string
  default     = "unix:///var/run/docker.sock"
}

variable "app_port" {
  description = "External port to expose Flask app on host"
  type        = number
  default     = 8080
}

