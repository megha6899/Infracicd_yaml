terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.56.0"
    }
  }
  backend "azurerm" {
    
    resource_group_name  = "todorg"
    storage_account_name = "todomystorage"
    container_name       = "todo123456789"
    key                  = "key.terraform.tfstate"
  }
}
provider "azurerm" {

  features {}
  subscription_id =""
 
}