terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

resource "docker_network" "app_network" {
  name   = "terraform-lab-network"
  driver = "bridge"
}

resource "docker_container" "nginx" {
  name  = var.container_name
  image = var.container_image

  ports {
    internal = var.internal_port
    external = var.external_port
  }

  networks_advanced {
    name = docker_network.app_network.name
  }
}
