terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
  backend "azurerm" {
    key                  = "mini_empresa.tfstate"
    container_name       = "tfstate"
    storage_account_name = "sttfstaterogal01"
    resource_group_name  = "rg-terraform-state"
  }
}
provider "azurerm" {
  features {}
}