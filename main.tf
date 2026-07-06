#configure Azure Provider

terraform{
    required_providers{
        azurerm = {
            source  = "hashicorp/azurerm"
            version = "~> 4.20.0"
        }
    }

    backend "azurerm" {
      resource_group_name  = "terraform-state-rg"
      storage_account_name  = "tfstatedev0202"
      container_name        = "tfstate"
      key                   = "terraform.tfstate"
    }
}

# Configure the Azure providers features
provider "azurerm" {
    subscription_id = "aa8b1c80-fe13-4956-ac37-349d3f9b3d97"
    features {}
}
locals {
  environment_config = {
    default = {
        vm_size = "Standard_B1ms"
        vm_count = 2
    }

    dev = {
        vm_size = "Standard_B1ms"
        vm_count = 1
    }

    prod = {
        vm_size = "Standard_B2ms"
        vm_count = 2
    }
  }
  current_config = local.environment_config[terraform.workspace]
}

#create a resource group
resource "azurerm_resource_group" "main" {
    name     =  "rg-${terraform.workspace}-${var.project_name}"
    location = var.location
    tags     = {
        environment = terraform.workspace
        project     = "terraform-demo"
    }
}

#create a virtual network
resource "azurerm_virtual_network" "main" {
    name                = "vnet-${terraform.workspace}-${var.project_name}"
    location            = azurerm_resource_group.main.location
    resource_group_name = azurerm_resource_group.main.name
    address_space       = var.address_space

    tags =  merge(var.tags, {
        
        project_code   = "233323"
    })
}


resource "azurerm_subnet" "main" {
    name                 = "subnet-${terraform.workspace}-${var.project_name}"
    resource_group_name  = azurerm_resource_group.main.name
    virtual_network_name = azurerm_virtual_network.main.name
    address_prefixes      = [var.subnet_address_prefix]

    

}

resource "azurerm_network_interface" "main" {
    count = local.current_config.vm_count
    name                = "nic-${terraform.workspace}-${var.project_name}-${count.index}"
    location            = azurerm_resource_group.main.location
    resource_group_name = azurerm_resource_group.main.name

    ip_configuration {
        name                          = "ipconfig-${terraform.workspace}-${var.project_name}-${count.index + 1}"
        subnet_id                     = azurerm_subnet.main.id
        private_ip_address_allocation = "Dynamic"
    }

    tags = merge(var.tags, {
        environment = terraform.workspace
        project_code = "233323"
    })
}

resource "azurerm_linux_virtual_machine" "main" {
    count               = local.current_config.vm_count
    name                = "vm-${terraform.workspace}-${var.project_name}-${count.index + 1}"
    location            = azurerm_resource_group.main.location
    resource_group_name = azurerm_resource_group.main.name
    size                = local.current_config.vm_size
    disable_password_authentication = false
    admin_username      = "adminuser"
    admin_password      = "P@ssw0rd123!"

    network_interface_ids = [
        azurerm_network_interface.main[count.index].id
    ]

    os_disk {
        caching              = "ReadWrite"
        storage_account_type = "Standard_LRS"
    }

    source_image_reference {
        publisher = "Canonical"
        offer     = "UbuntuServer"
        sku       = "18.04-LTS"
        version   = "latest"
    }

    tags = merge(var.tags, {
        environment = terraform.workspace
        project_code = "233323"
    })
}
