# Variable para manejar puertos de nginx (por workspace)
variable "nginx_external_ports" {
  description = "Puertos externos para las apps NGINX según el workspace"
  type        = map(list(number))
}