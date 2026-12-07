variable "proxmox_endpoint" {
  description = "URL de la API de Proxmox VE"
  type        = string
}

variable "proxmox_api_token" {
  description = "Token de API del usuario de automatización en Proxmox"
  type        = string
  sensitive   = true
}

variable "ssh_public_key" {
  description = "Ruta a la llave pública SSH para Cloud-Init"
  type        = string
}
