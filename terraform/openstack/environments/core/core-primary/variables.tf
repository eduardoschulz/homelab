variable "ssh_authorized_keys" { type = list(string) }
variable "k8s_version" {
  type    = string
  default = "1.37"
}
