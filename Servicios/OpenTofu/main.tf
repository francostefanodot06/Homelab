resource "proxmox_virtual_environment_vm" "debian_vm" {
  name        = "debian-vm-01"
  description = "Aprovisionada con OpenTofu"
  node_name   = "pve-node-01"
  vm_id       = 300

  clone {
    vm_id = 9000
    full  = true
  }

  agent {
    enabled = true
  }

  cpu {
    cores = 2
    type  = "host"
  }

  memory {
    dedicated = 2048
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    size         = 12
  }

  network_device {
    bridge = "vmbr0"
  }

  initialization {
    datastore_id = "local-lvm"

    ip_config {
      ipv4 {
        address = "192.168.1.150/24"
        gateway = "192.168.1.1"
      }
    }

    user_account {
      username = "devops"
      keys     = [trimspace(file(var.ssh_public_key))]
    }
  }
}
