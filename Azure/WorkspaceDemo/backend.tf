terraform {
  backend "azurerm" {
    resource_group_name  = "AmexRGSA"
    storage_account_name = "amexsanov29"
    container_name       = "statefile"
    key                  = "azure-workspace-demo/terraform.tfstate"
  }
}