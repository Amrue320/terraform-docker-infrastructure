resource "docker_network" "devops_network" {
  name = "devops-network"
}
resource "docker_image" "frontend" {
  name = "frontend-app"
}

resource "docker_container" "frontend" {
  name = "frontend"

  image = docker_image.frontend.name

  networks_advanced {
    name = docker_network.devops_network.name
  }

  ports {
    internal = 80
    external = 8083
  }
}
resource "docker_image" "backend" {
  name = "backend-app"
}

resource "docker_container" "backend" {
  name = "backend"

  image = docker_image.backend.name

  networks_advanced {
    name = docker_network.devops_network.name
  }

  ports {
    internal = 5000
    external = 5000
  }
}
resource "docker_container" "mysql" {

  image = "mysql:8.0"

  name = "mysql"

  env = [
    "MYSQL_ROOT_PASSWORD=password"
  ]

  networks_advanced {
    name = docker_network.devops_network.name
  }
}