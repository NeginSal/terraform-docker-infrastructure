resource "docker_container" "nginx" {
  name  = var.container_name
  image = var.container_image

  ports {
    internal = var.internal_port
    external = var.external_port
  }

  networks_advanced {
    name = var.network_name
  }
}