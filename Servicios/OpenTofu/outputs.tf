output "vm_id" {
  value = proxmox_virtual_environment_vm.debian_vm.vm_id
}

output "vm_ipv4" {
  value = proxmox_virtual_environment_vm.debian_vm.ipv4_addresses
}

resource "local_file" "ansible_inventory" {
  filename = "${path.module}/inventory.ini"
  content  = <<-EOT
    [tofu_nodes]
    ${proxmox_virtual_environment_vm.debian_vm.name} ansible_host=192.168.1.150 ansible_user=devops
  EOT
}
