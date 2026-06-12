# ☁️ CLOUD PROVIDER SPECIFICATION
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

# 🏢 THE CORE RESOURCE GROUP (The physical data center boundary)
resource "azurerm_resource_group" "network_rg" {
  name     = "production_infrastructure_rg"
  location = "East US"
}

# 🌐 THE VIRTUAL NETWORK MATRIX (VNet)
resource "azurerm_virtual_network" "public_vnet" {
  name                = "production_public_vnet"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.network_rg.location
  resource_group_name = azurerm_resource_group.network_rg.name
}

# 📍 THE FRONTEND PUBLIC SUBNET ZONE
resource "azurerm_subnet" "frontend_subnet" {
  name                 = "frontend_public_subnet"
  resource_group_name  = azurerm_resource_group.network_rg.name
  virtual_network_name = azurerm_virtual_network.public_vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}