#configure Azure Provider

terraform{
    required_providers{
        azurerm = {
            source  = "hashicorp/azurerm"
            version = "~> 4.20.0"
        }
    }
}

# Configure the Azure providers features
provider "azurerm" {
    subscription_id = aa8b1c80-fe13-4956-ac37-349d3f9b3d97"
    features {}
}

#create a resource group
resource "azurerm_resource_group" "main" {
    name     = "rg-terraform-demo"
    location = "West US 2"
    tags     = {
        environment = "dev"
        project     = "terraform-demo"
    }
}

#create a virtual network
resource "azurerm_virtual_network" "main" {
    name                = "vnet"
    location            = azurerm_resource_group.main.location
    resource_group_name = azurerm_resource_group.main.name
    address_space       = ["10.0.0.0/24"]

    tags = {
         managed_by = "terraform"
         cost_center = "engineering"
         owner       = "dev-team"
    }
}