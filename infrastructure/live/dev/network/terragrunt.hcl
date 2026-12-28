include "root" {
  path = find_in_parent_folders("terragrunt.hcl")
}

terraform {
  source = "../../../modules/network"
}

inputs = {
  resource_group_name = "rg-agentic-dev"
  vnet_name           = "vnet-agentic-dev"
  vnet_cidr           = ["10.40.0.0/16"]
  aks_subnet_name     = "snet-aks"
  aks_subnet_cidr     = ["10.40.0.0/20"]
  private_endpoint_subnet_name = "snet-private-endpoints"
  private_endpoint_subnet_cidr = ["10.40.16.0/24"]
}
