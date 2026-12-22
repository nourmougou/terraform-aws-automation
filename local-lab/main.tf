terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}
resource "docker_network" "lab_network" {
  name = var.network_name
}
resource "docker_image" "nginx" {
  name         = "nginx:1.27"
  keep_locally = true
}
resource "docker_container" "nginx" {
  name  = var.container_name
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.lab_network.name
  }

  ports {
    internal = 80
    external = var.container_port
  }
}