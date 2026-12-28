output "agent_identity_ids" {
  value = { for name, identity in azurerm_user_assigned_identity.agent : name => identity.id }
}

output "agent_client_ids" {
  value = { for name, identity in azurerm_user_assigned_identity.agent : name => identity.client_id }
}

output "agent_principal_ids" {
  value = { for name, identity in azurerm_user_assigned_identity.agent : name => identity.principal_id }
}
