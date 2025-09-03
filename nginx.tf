########################################
# Apps NGINX (3 instancias con puertos desde 81 en DEV)
########################################

resource "docker_container" "app1" {
  name  = "app1-${terraform.workspace}"
  image = "nginx:stable-alpine3.21-perl"

  networks_advanced { name = docker_network.app_net.name }

  ports {
    internal = 80
    external = var.nginx_external_ports[terraform.workspace][0]
  }
}

resource "docker_container" "app2" {
  name  = "app2-${terraform.workspace}"
  image = "nginx:stable-alpine3.21-perl"

  networks_advanced { name = docker_network.app_net.name }

  ports {
    internal = 80
    external = var.nginx_external_ports[terraform.workspace][1]
  }
}

resource "docker_container" "app3" {
  name  = "app3-${terraform.workspace}"
  image = "nginx:stable-alpine3.21-perl"

  networks_advanced { name = docker_network.app_net.name }

  ports {
    internal = 80
    external = var.nginx_external_ports[terraform.workspace][2]
  }
}

########################################
# Redis
########################################
resource "docker_container" "redis" {
  name  = "redis-${terraform.workspace}"
  image = "redis:alpine"
  networks_advanced { name = docker_network.persistence_net.name }
}

########################################
# Postgres
########################################
resource "docker_container" "postgres" {
  name  = "postgres-${terraform.workspace}"
  image = "postgres:13-alpine"
  env   = ["POSTGRES_PASSWORD=postgres"]
  networks_advanced { name = docker_network.persistence_net.name }
}

########################################
# Grafana
########################################
resource "docker_container" "grafana" {
  name  = "grafana-${terraform.workspace}"
  image = "grafana/grafana:latest"

  networks_advanced { name = docker_network.monitor_net.name }

  ports {
    internal = 3000
    external = 3001
  }
}