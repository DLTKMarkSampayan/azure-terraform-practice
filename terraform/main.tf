data "azurerm_resource_group" "workload" {
  name = var.workload_rg_name
}

resource "azurerm_virtual_network" "main" {
  name                = "vnet-tf-practice"
  resource_group_name = data.azurerm_resource_group.workload.name
  location            = data.azurerm_resource_group.workload.location
  address_space       = ["10.0.0.0/16"]

  tags = {
    managed_by  = "terraform"
    project     = "azure-terraform-practice"
    environment = "practice"
  }

  lifecycle {
    ignore_changes = [tags["tnt:support:level"]]
  }
}

resource "azurerm_subnet" "default" {
  name                 = "snet-default"
  resource_group_name  = data.azurerm_resource_group.workload.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = ["10.0.1.0/24"]
}
