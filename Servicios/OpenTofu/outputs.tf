output "lxc_ips" {
  value = { for k, v in var.lxcs : k => v.ip }
}

resource "local_file" "ansible_cfg" {
  filename = "${path.module}/ansible.cfg"
  content  = <<-EOT
    [defaults]
    inventory = ./inventory.ini
    host_key_checking = False
    remote_user = root
  EOT
}

resource "local_file" "ansible_inventory" {
  filename = "${path.module}/inventory.ini"
  content  = <<-EOT
    [tofu_lxcs]
    %{for name, cfg in var.lxcs~}
    ${name} ansible_host=${cfg.ip}
    %{endfor~}

    [monitored_hosts]
    %{for name, cfg in var.lxcs~}
    %{if cfg.monitored~}
    ${name} ansible_host=${cfg.ip}
    %{endif~}
    %{endfor~}

    [docker_nodes]
    %{for name, cfg in var.lxcs~}
    %{if cfg.docker~}
    ${name} ansible_host=${cfg.ip}
    %{endif~}
    %{endfor~}
  EOT
}

resource "local_file" "prometheus_targets" {
  filename = "${path.module}/prometheus_targets.json"
  content = jsonencode([
    for name, cfg in var.lxcs : {
      targets = ["${cfg.ip}:9100"]
      labels = {
        instance   = name
        node       = cfg.node
        managed_by = "opentofu"
      }
    } if cfg.monitored
  ])
}
