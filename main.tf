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
  name  = "terraform-lab-nginx"
  image = "nginx:alpine"

  ports {
    internal = 80
    external = 8088
  }

  networks_advanced {
    name = docker_network.app_network.name
  }
}
