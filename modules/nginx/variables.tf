variable "container_name" {
  description = "Name of the Docker container"
  type        = string
}

variable "container_image" {
  description = "Docker image used by the container"
  type        = string
}

variable "internal_port" {
  description = "Internal port of the container"
  type        = number
}

variable "external_port" {
  description = "External port exposed on the host"
  type        = number
}

variable "network_name" {
  description = "Name of the Docker network"
  type        = string
}