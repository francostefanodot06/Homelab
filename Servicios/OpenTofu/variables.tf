variable "proxmox_endpoint" {
  description = "URL de la API de Proxmox VE"
  type        = string
}

variable "proxmox_api_token" {
  description = "Token de API de OpenTofu"
  type        = string
  sensitive   = true
}

variable "ssh_public_key" {
  description = "Ruta a la llave pública SSH para inyectar en root"
  type        = string
}

variable "default_lxc_template" {
  description = "Plantilla base LXC en Proxmox"
  type        = string
  default     = "local:vztmpl/debian-12-standard_12.12-1_amd64.tar.zst"
}

variable "lxcs" {
  description = "Mapa declarativo de contenedores LXC gestionados por OpenTofu"
  type = map(object({
    vmid      = number
    node      = string
    ip        = string
    cores     = number
    memory    = number
    disk_size = number
    storage   = optional(string, "local-lvm")
    monitored = optional(bool, true)
    docker    = optional(bool, false)
  }))

  default = {}
}
