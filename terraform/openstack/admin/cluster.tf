# resource "openstack_containerinfra_clustertemplate_v1" "k8s" {
#   name                  = "k8s-template"
#   coe                   = "kubernetes"
#   image                 = openstack_images_image_v2.fedora-coreos.id
#   server_type           = "vm"
#   keypair_id = openstack_compute_keypair_v2.eduardo.name
#   external_network_id   = "dc09fbe1-1004-4691-b14a-839f1744ee35"
#   dns_nameserver        = "1.1.1.1"
#   flavor                = "tmp"
#   master_flavor         = "tmp"
#   network_driver        = "calico"
#   volume_driver         = "cinder"
#   docker_storage_driver = "overlay2"
#   docker_volume_size    = 20
#   master_lb_enabled     = false
#   floating_ip_enabled   = true
#   tls_disabled          = false
#   public                = true
#   registry_enabled      = false
#
#   labels = {
#     kube_tag            = "v1.31.1-rancher1"
#     container_runtime   = "containerd"
#     cloud_provider_enabled = "true"
#     boot_volume_size    = "20"
#     boot_volume_type    = "__DEFAULT__"
#   }
# }
#
# resource "openstack_containerinfra_cluster_v1" "k8s" {
#   name                = "k8s-cluster"
#   cluster_template_id = openstack_containerinfra_clustertemplate_v1.k8s.id
#   keypair = openstack_compute_keypair_v2.eduardo.name
#
#   master_count = 1
#   node_count   = 2
#
#   # Opcionais: sobrescrevem o template
#   # flavor        = "m1.large"
#   # master_flavor = "m1.medium"
#
#   floating_ip_enabled = true
#   merge_labels        = true
#   create_timeout      = 60   # minutos
#
#   labels = {
#     # labels extras do cluster, se precisar
#   }
# }
#
# output "k8s_api_address" {
#   value = openstack_containerinfra_cluster_v1.k8s.api_address
# }
#
# output "k8s_kubeconfig" {
#   value     = openstack_containerinfra_cluster_v1.k8s.kubeconfig
#   sensitive = true
# }
# resource "openstack_compute_keypair_v2" "eduardo" {
#   name       = "eduardo-pubkey"
#   public_key = file("~/.ssh/id_ed25519.pub")   # ajuste para o seu arquivo .pub
# }
