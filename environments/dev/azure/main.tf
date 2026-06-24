resource "azurerm_resource_group" "hybrid-rg" {
  name     = "${var.project_name}-rg"
  location = var.location
  tags = {
    Name = "${var.project_name}-rg"
  }
}

resource "azurerm_virtual_network" "hybrid_VNet" {
  name                = "${var.project_name}-VNet"
  resource_group_name = azurerm_resource_group.hybrid-rg.name
  address_space       = var.vnet-address-space
  location            = var.location
}

resource "azurerm_subnet" "pub_subnets" {

  virtual_network_name = azurerm_virtual_network.hybrid_VNet.name
  address_prefixes     = var.pub_subnet-address-prefixes
  resource_group_name  = azurerm_resource_group.hybrid-rg.name
  name                 = "${var.project_name}-public-subnet"
}

resource "azurerm_subnet" "gateway_subnets" {

  virtual_network_name = azurerm_virtual_network.hybrid_VNet.name
  address_prefixes     = var.gateway_subnet-address-prefixes
  resource_group_name  = azurerm_resource_group.hybrid-rg.name
  name                 = "GatewaySubnet"
}