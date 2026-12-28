variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "aks_oidc_issuer_url" { type = string }
variable "agent_namespace" {
  type    = string
  default = "agentic-system"
}
variable "tags" {
  type    = map(string)
  default = {}
}

variable "tenant_id" { type = string }
