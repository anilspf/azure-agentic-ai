include "root" {
  path = find_in_parent_folders("terragrunt.hcl")
}

terraform {
  source = "../../../modules/aks"
}

dependency "network" {
  config_path = "../network"
  mock_outputs = {
    resource_group_name = "rg-agentic-dev"
    aks_subnet_id       = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-agentic-dev/providers/Microsoft.Network/virtualNetworks/vnet-agentic-dev/subnets/snet-aks"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

inputs = {
  resource_group_name = dependency.network.outputs.resource_group_name
  aks_subnet_id       = dependency.network.outputs.aks_subnet_id
  cluster_name        = "aks-agentic-dev"
  dns_prefix          = "aks-agentic-dev"
  kubernetes_version  = null
  system_node_count   = 2
  system_node_vm_size = "Standard_D4s_v5"
}
