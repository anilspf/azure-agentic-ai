locals {
  identities = {
    monitoring = "sa-monitoring-agent"
    security   = "sa-security-agent"
    deployment = "sa-deployment-agent"
    mcp        = "sa-mcp-executor"
    supervisor = "sa-supervisor"
  }
}

resource "azurerm_user_assigned_identity" "agent" {
  for_each            = local.identities
  name                = "id-agentic-${each.key}"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags
}

# Monitoring agent: read monitoring data only.
resource "azurerm_role_assignment" "monitoring_reader" {
  scope                = data.azurerm_resource_group.target.id
  role_definition_name = "Monitoring Reader"
  principal_id         = azurerm_user_assigned_identity.agent["monitoring"].principal_id
}

# Security agent: read resource configuration and security posture only.
resource "azurerm_role_assignment" "security_reader" {
  scope                = data.azurerm_resource_group.target.id
  role_definition_name = "Reader"
  principal_id         = azurerm_user_assigned_identity.agent["security"].principal_id
}

resource "azurerm_role_assignment" "security_posture_reader" {
  scope                = data.azurerm_resource_group.target.id
  role_definition_name = "Security Reader"
  principal_id         = azurerm_user_assigned_identity.agent["security"].principal_id
}

data "azurerm_resource_group" "target" {
  name = var.resource_group_name
}

# Federated credentials bind each identity to one exact Kubernetes service account.
resource "azurerm_federated_identity_credential" "agent" {
  for_each            = local.identities
  name                = "fic-agentic-${each.key}"
  resource_group_name = var.resource_group_name
  parent_id           = azurerm_user_assigned_identity.agent[each.key].id
  audience            = ["api://AzureADTokenExchange"]
  issuer              = var.aks_oidc_issuer_url
  subject             = "system:serviceaccount:${var.agent_namespace}:${each.value}"
}

# Deliberately no Azure role assignment for supervisor, deployment, or MCP identities.
# Grant write access only after the approval service, resource allowlist, and custom role
# have been reviewed and tested. Do not assign Contributor or Owner to agent identities.
