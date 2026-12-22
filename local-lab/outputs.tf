output "container_name" {
  value = docker_container.nginx.name
}

output "application_url" {
  value = "http://localhost:${var.container_port}"
}

output "docker_network" {
  value = docker_network.lab_network.name
}