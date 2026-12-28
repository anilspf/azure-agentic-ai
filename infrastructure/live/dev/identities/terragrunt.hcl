include "root" {
  path = find_in_parent_folders("terragrunt.hcl")
}

terraform {
  source = "../../../modules/identities"
}

dependency "aks" {
  config_path = "../aks"
  mock_outputs = {
    oidc_issuer_url = "https://issuer.example.invalid/"
    cluster_id      = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-agentic-dev/providers/Microsoft.ContainerService/managedClusters/aks-agentic-dev"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

inputs = {
  resource_group_name = "rg-agentic-dev"
  aks_oidc_issuer_url = dependency.aks.outputs.oidc_issuer_url
  agent_namespace     = "agentic-system"
}
