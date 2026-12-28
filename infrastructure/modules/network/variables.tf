variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "vnet_name" { type = string }
variable "vnet_cidr" { type = list(string) }
variable "aks_subnet_name" { type = string }
variable "aks_subnet_cidr" { type = list(string) }
variable "private_endpoint_subnet_name" { type = string }
variable "private_endpoint_subnet_cidr" { type = list(string) }
variable "tags" {
  type    = map(string)
  default = {}
}

variable "tenant_id" { type = string }
