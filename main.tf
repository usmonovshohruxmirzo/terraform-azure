# Get the active subscription details from the authenticated context
data "azurerm_client_config" "current" {}

# Get the location of the existing resource group
data "azurerm_resource_group" "existing" {
  name = var.resource_group_name
}

# Manage the existing resource group through Terraform
resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = data.azurerm_resource_group.existing.location

  tags = var.tags
}

# Import the existing resource group into Terraform state
import {
  to = azurerm_resource_group.main
  id = "/subscriptions/${coalesce(var.subscription_id, data.azurerm_client_config.current.subscription_id)}/resourceGroups/${var.resource_group_name}"
}

# Storage Account
resource "azurerm_storage_account" "main" {
  name                     = var.storage_account_name
  resource_group_name      = azurerm_resource_group.main.name
  location                 = azurerm_resource_group.main.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"

  https_traffic_only_enabled = true
  min_tls_version            = "TLS1_2"

  tags = var.tags
}

# Virtual Network
resource "azurerm_virtual_network" "main" {
  name                = var.virtual_network_name
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  address_space       = var.address_space

  tags = var.tags
}

# Standalone Subnet resources
resource "azurerm_subnet" "main" {
  for_each = var.subnets

  name                 = var.subnets[each.key].name
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = each.value.address_prefixes
}
