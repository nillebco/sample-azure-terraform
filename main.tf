provider "azurerm" {
  features {}
  # Terraform automatically attempts to register the Azure Resource Providers it supports, to
  # ensure it is able to provision resources.
  # If you don't have permission to register Resource Providers you may wish to disable this
  # functionality by adding the following to the Provider block:
  # 
  # provider "azurerm" {
  #   resource_provider_registrations = "none"
  # }
  # 
  # Please note that if you opt out of Resource Provider Registration and Terraform tries
  # to provision a resource from a Resource Provider which is unregistered, then the errors
  # may appear misleading - for example:
  # 
  # > API version 2019-XX-XX was not found for Microsoft.Foo
  resource_provider_registrations = "none"
}

resource "azurerm_resource_group" "example" {
  name     = "example-resources"
  location = "West Europe"
}

resource "azurerm_storage_account" "example" {
  name                     = "examplestorageacc"
  resource_group_name      = azurerm_resource_group.example.name
  location                 = azurerm_resource_group.example.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  infrastructure_encryption_enabled = true

  # Deny by default; only the IPs/CIDRs listed in allowed_ip_ranges (and trusted
  # Azure services) can reach the data plane. Set your public IP, e.g. in .env:
  #   TF_VAR_allowed_ip_ranges='["203.0.113.4"]'
  network_rules {
    default_action = "Deny"
    bypass         = ["AzureServices"]
    ip_rules       = var.allowed_ip_ranges
  }
}
