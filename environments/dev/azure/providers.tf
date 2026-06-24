terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.74.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "rg-fedops-tfstate"
    storage_account_name = "stfedopstfstate"
    container_name       = "tfstate"
    key                  = "dev/hybrid-terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}

