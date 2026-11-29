variable "project_id"          { type = string }
variable "name_prefix"         { type = string }
variable "image_id"            { type = string }
variable "network_id"          { type = string }
variable "subnet_id"           { type = string }
variable "fixed_ip"            { type = string }
variable "k8s_version"         { type = string }
variable "ssh_authorized_keys" { type = list(string) }

variable "security_group_ids" {
  type    = list(string)
  default = []
}

variable "flavor" {
  type    = object({ ram = number, vcpus = number, disk = number })
  default = { ram = 4096, vcpus = 4, disk = 20 }
}
