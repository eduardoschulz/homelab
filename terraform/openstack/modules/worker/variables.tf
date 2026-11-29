variable "project_id"   { type = string }
variable "name_prefix"  { type = string }
variable "image_id"     { type = string }
variable "network_id"   { type = string }

variable "worker_count" {
  type    = number
  default = 0 # where 0 means obviosly disabled
}

variable "flavor" {
  type = object({ ram = number, vcpus = number, disk = number })
  default = { ram = 8192, vcpus = 4, disk = 20 }
}


variable "k8s_version"         { type = string }
variable "api_endpoint"        { type = string }
variable "ca_cert_hash" {
  type    = string
  default = null
}
variable "ssh_authorized_keys" { type = list(string) }
variable "join_token" {
  type      = string
  sensitive = true
}

variable "security_groups" {
  type    = list(string)
  default = ["default"]
}
