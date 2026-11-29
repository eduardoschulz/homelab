resource "random_string" "token_id" {
  length  = 6
  special = false
  upper   = false
}

resource "random_string" "token_secret" {
  length  = 16
  special = false
  upper   = false
}

locals {
  token = "${random_string.token_id.result}.${random_string.token_secret.result}"
}

resource "openstack_compute_flavor_v2" "cp" {
  name      = "${var.name_prefix}-k8s-controlplane"
  ram       = var.flavor.ram
  vcpus     = var.flavor.vcpus
  disk      = var.flavor.disk
  is_public = false
}

resource "openstack_compute_flavor_access_v2" "cp" {
  tenant_id = var.project_id
  flavor_id = openstack_compute_flavor_v2.cp.id
}

resource "openstack_networking_port_v2" "cp" {
  name               = "${var.name_prefix}-controlplane"
  network_id         = var.network_id
  security_group_ids = var.security_group_ids

  fixed_ip {
    subnet_id  = var.subnet_id
    ip_address = var.fixed_ip
  }
}

resource "openstack_compute_instance_v2" "controlplane" {
  name         = "${var.name_prefix}-controlplane"
  image_id     = var.image_id
  flavor_id    = openstack_compute_flavor_access_v2.cp.flavor_id
  config_drive = true

  user_data = templatefile("${path.module}/cloud-init.yaml.tftpl", {
    hostname    = "${var.name_prefix}-controlplane"
    ssh_keys    = var.ssh_authorized_keys
    k8s_version = var.k8s_version
    ip          = var.fixed_ip
    token       = local.token
  })

  network {
    port = openstack_networking_port_v2.cp.id
  }
}
