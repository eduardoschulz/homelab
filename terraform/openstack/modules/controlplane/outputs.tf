output "api_endpoint" {
  value = "${openstack_networking_port_v2.cp.all_fixed_ips[0]}:6443"
}

output "join_token" {
  value     = local.token
  sensitive = true
}
