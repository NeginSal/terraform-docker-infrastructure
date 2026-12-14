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
  name   = local.network_name
  driver = "bridge"
}

module "nginx" {
  source = "./modules/nginx"

  container_name  = var.container_name
  container_image = var.container_image
  internal_port   = var.internal_port
  external_port   = var.external_port
  network_name    = docker_network.app_network.name
}
