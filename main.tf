terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "tfstate-rg-6536"
    storage_account_name = "tfstatestorage6536"
    container_name       = "terraform-state"
    key                  = "jenkins-demo-6536.tfstate"
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
  client_id       = var.client_id
  client_secret   = var.client_secret
  tenant_id       = var.tenant_id
}

resource "azurerm_resource_group" "rg" {
  name     = "JenkinsTerraformRG-6536"
  location = "East US"
}

resource "azurerm_virtual_network" "vnet" {
  name                = "JenkinsVNet-6536"
  address_space       = ["10.10.0.0/16"]
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}
