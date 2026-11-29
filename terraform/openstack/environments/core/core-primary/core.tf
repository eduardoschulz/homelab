data "openstack_identity_auth_scope_v3" "current" {
  name = "current"
}

resource "openstack_networking_secgroup_v2" "k8s" {
  name = "k8s"
}

resource "openstack_networking_secgroup_rule_v2" "intra" {
  direction         = "ingress"
  ethertype         = "IPv4"
  remote_group_id   = openstack_networking_secgroup_v2.k8s.id
  security_group_id = openstack_networking_secgroup_v2.k8s.id
}

resource "openstack_networking_secgroup_rule_v2" "ssh_api" {
  for_each          = toset(["22", "6443"])
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = each.value
  port_range_max    = each.value
  remote_ip_prefix  = "192.168.0.0/24"
  security_group_id = openstack_networking_secgroup_v2.k8s.id
}

module "controlplane" {
  source              = "../../../modules/controlplane"
  name_prefix         = "core-primary"
  project_id          = data.openstack_identity_auth_scope_v3.current.project_id
  image_id            = openstack_images_image_v2.ubuntu2604.id
  network_id          = openstack_networking_network_v2.nw_ext1.id
  subnet_id           = openstack_networking_subnet_v2.sn_ext1.id
  fixed_ip            = "192.168.0.230"
  security_group_ids  = [openstack_networking_secgroup_v2.k8s.id]
  k8s_version         = var.k8s_version
  ssh_authorized_keys = var.ssh_authorized_keys
}

module "worker" {
  source              = "../../../modules/worker"
  worker_count        = 3
  name_prefix         = "core-primary"
  project_id          = data.openstack_identity_auth_scope_v3.current.project_id
  image_id            = openstack_images_image_v2.ubuntu2604.id
  network_id          = openstack_networking_network_v2.nw_ext1.id
  security_groups     = [openstack_networking_secgroup_v2.k8s.name]
  k8s_version         = var.k8s_version
  ssh_authorized_keys = var.ssh_authorized_keys
  api_endpoint        = module.controlplane.api_endpoint
  join_token          = module.controlplane.join_token
}
