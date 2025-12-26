variable "namespace" {
  description = "Namespace for the app"
  type        = string
  default     = "flask-app-ns"
}

variable "kubeconfig_path" {
  description = "Path to kubeconfig file"
  type        = string
  default     = "/home/djay/remote-k8s-config"
}
