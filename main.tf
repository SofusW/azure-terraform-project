terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "test-rs" {
  name     = "rg-terraform-vm"
  location = var.location
}

module "network" {
  source              = "./modules/network"
  location            = azurerm_resource_group.test-rs.location
  resource_group_name = azurerm_resource_group.test-rs.name
}

module "compute" {
  source              = "./modules/compute"
  location            = azurerm_resource_group.test-rs.location
  resource_group_name = azurerm_resource_group.test-rs.name
  vm_size             = var.vm_size
  admin_username      = var.admin_username
  subnet_id           = module.network.subnet_id
  nsg_id              = module.network.nsg_id
  ssh_public_key      = var.ssh_public_key
}

module "database" {
  source              = "./modules/database"
  location            = azurerm_resource_group.test-rs.location
  resource_group_name = azurerm_resource_group.test-rs.name
  db_admin_username   = var.db_admin_username
  vm_public_ip        = module.compute.vm_public_ip
}