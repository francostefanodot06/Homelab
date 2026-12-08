resource "proxmox_virtual_environment_container" "lxcs" {
  for_each = var.lxcs

  description  = "Provisioned by OpenTofu - ${each.key}"
  node_name    = each.value.node
  vm_id        = each.value.vmid
  unprivileged = true
  started      = true

  features {
    nesting = true
  }

  cpu {
    cores = each.value.cores
  }

  memory {
    dedicated = each.value.memory
    swap      = 512
  }

  disk {
    datastore_id = each.value.storage
    size         = each.value.disk_size
  }

  network_interface {
    name   = "eth0"
    bridge = "vmbr0"
  }

  operating_system {
    template_file_id = var.default_lxc_template
    type             = "debian"
  }

  initialization {
    hostname = each.key

    dns {
      servers = ["192.168.88.1", "1.1.1.1"]
    }

    ip_config {
      ipv4 {
        address = "${each.value.ip}/24"
        gateway = "192.168.88.1"
      }
    }

    user_account {
      keys = [trimspace(file(var.ssh_public_key))]
    }
  }
}
