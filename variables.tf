variable "container_name" {
  description = "Name of the Docker container"
  type        = string
  default     = "terraform-lab-nginx"
}

variable "container_image" {
  description = "Docker image used by the container"
  type        = string
  default     = "nginx:alpine"
}

variable "internal_port" {
  description = "Internal port of the container"
  type        = number
  default     = 80
}

variable "external_port" {
  description = "External port exposed on the host"
  type        = number
  default     = 8088
}