variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "aks_subnet_id" { type = string }
variable "cluster_name" { type = string }
variable "dns_prefix" { type = string }
variable "kubernetes_version" {
  type    = string
  default = null
}
variable "system_node_count" {
  type    = number
  default = 2
}
variable "system_node_vm_size" {
  type    = string
  default = "Standard_D4s_v5"
}
variable "tags" {
  type    = map(string)
  default = {}
}

variable "tenant_id" { type = string }
