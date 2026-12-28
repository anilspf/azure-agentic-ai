variable "location" {
  type    = string
  default = "centralindia"
}

variable "resource_group_name" {
  type    = string
  default = "rg-agentic-tfstate"
}

variable "storage_account_prefix" {
  type    = string
  default = "stagentictf"
}

variable "tags" {
  type = map(string)
  default = {
    project     = "azure-agentic-ai"
    environment = "bootstrap"
    managed_by  = "terraform"
  }
}
