# creates nova instaces to connect to a kubernetes cluster

resource "openstack_compute_flavor_v2" "worker" {
  name      = "${var.name_prefix}-k8s-worker"
  ram       = var.flavor.ram
  vcpus     = var.flavor.vcpus
  disk      = var.flavor.disk
  is_public = false
}

resource "openstack_compute_flavor_access_v2" "worker" {
  tenant_id = var.project_id
  flavor_id = openstack_compute_flavor_v2.worker.id
}

resource "openstack_compute_instance_v2" "worker" {
  count        = var.worker_count
  name         = "${var.name_prefix}-worker-${count.index + 1}"
  image_id     = var.image_id
  flavor_id    = openstack_compute_flavor_access_v2.worker.flavor_id
  config_drive = true

  security_groups = var.security_groups

  user_data = templatefile("${path.module}/cloud-init.yaml.tftpl", {
    hostname     = "${var.name_prefix}-worker-${count.index + 1}"
    ssh_keys     = var.ssh_authorized_keys
    k8s_version  = var.k8s_version
    api_endpoint = var.api_endpoint
    token        = var.join_token
    ca_hash      = var.ca_cert_hash
  })

  network {
    uuid = var.network_id
  }
}
