terraform {
  required_version = ">=1.17"
  required_providers {
    azurerm={
        source = "hashicorp/azurerm"
        version = ">5.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "StageRG"
    storage_account_name = "terraformstatergamex123"
    container_name       = "tfstate"
    key                  = "prod.terraform.tfstate"

  }
}
  provider "azurerm" {
    features {}
  
}