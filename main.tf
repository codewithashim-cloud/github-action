# We strongly recommend using the required_providers block to set the
# Azure Provider source and version being used
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=5.0.0"
    }
  }
  
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
}

# Create a resource group
resource "azurerm_resource_group" "rg_resource" {
  name     = "Platform_RG2"
  location = var.location

  tags = var.tags
}

# Create a virtual network within the resource group
resource "azurerm_virtual_network" "vnet_resource" {
  name                = "Platform_RG2_vnet1"
  resource_group_name = azurerm_resource_group.rg_resource.name
  location            = azurerm_resource_group.rg_resource.location
  address_space       = ["172.16.0.0/16"]

  tags = var.tags
}

resource "azurerm_subnet" "subnet_resource1" {
  name                 = "Platform_RG2_subnet1"
  resource_group_name  = azurerm_resource_group.rg_resource.name
  virtual_network_name = azurerm_virtual_network.vnet_resource.name
  address_prefixes     = ["172.16.1.0/24"]
}

resource "azurerm_subnet" "subnet_resource2" {
  name                 = "Platform_RG2_subnet2"
  resource_group_name  = azurerm_resource_group.rg_resource.name
  virtual_network_name = azurerm_virtual_network.vnet_resource.name
  address_prefixes     = ["172.16.2.0/24"]
}

resource "azurerm_subnet" "subnet_resource3" {
  name                 = "Platform_RG2_subnet3"
  resource_group_name  = azurerm_resource_group.rg_resource.name
  virtual_network_name = azurerm_virtual_network.vnet_resource.name
  address_prefixes     = ["172.16.3.0/24"]
}

module "vm_module1" {
  source              = "./modules/vm"
  name                = "${var.prefix}-vm1"
  resource_group_name = azurerm_resource_group.rg_resource.name
  location            = azurerm_resource_group.rg_resource.location
  subnet_id           = azurerm_subnet.subnet_resource1.id
  vm_size             = var.vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  tags                = var.tags
}




