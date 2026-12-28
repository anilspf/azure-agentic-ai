# Replace the placeholders after running infrastructure/bootstrap.
locals {
  location            = "centralindia"
  subscription_id     = "REPLACE_WITH_SUBSCRIPTION_ID"
  tenant_id           = "REPLACE_WITH_TENANT_ID"
  state_resource_group = "rg-agentic-tfstate"
  state_storage_account = "REPLACE_WITH_BOOTSTRAP_OUTPUT"
  state_container       = "tfstate"
}

remote_state {
  backend = "azurerm"
  config = {
    resource_group_name  = local.state_resource_group
    storage_account_name = local.state_storage_account
    container_name       = local.state_container
    key                  = "${path_relative_to_include()}/terraform.tfstate"
    use_azuread_auth     = true
    subscription_id      = local.subscription_id
    tenant_id            = local.tenant_id
  }
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite"
  }
}

generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite"
  contents  = <<EOF
provider "azurerm" {
  features {}
  subscription_id = "${local.subscription_id}"
}
EOF
}

inputs = {
  location   = local.location
  tenant_id  = local.tenant_id
}
