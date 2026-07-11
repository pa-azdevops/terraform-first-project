locals{
    resource_suffix = "${var.environment}-${var.team_name}-${var.project_name}-compute"

    common_tags = merge(
        var.tags, {
            environment = var.environment
            team        = var.team_name
            project     = var.project_name
            managed_by  = "terraform"
            module_name = "compute"
        }
    )
}

resource "azurerm_resource_group" "main" {
  name     = "rg-${local.resource_suffix}"
  location = var.location

  tags = local.common_tags
}

resource "azurerm_virtual_network" "main" {
  name                = "vnet-${local.resource_suffix}"
  address_space       = var.address_space
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name

  tags = local.common_tags
}

resource "azurerm_subnet" "main" {
  name                 = "subnet-${local.resource_suffix}"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name

  address_prefixes = var.subnet_address_prefix
}

resource "azurerm_network_interface" "main" {
  count               = var.vm_count
  name                = "${local.resource_suffix}-nic-${count.index}"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.main.id
    private_ip_address_allocation = "Dynamic"
  }

  tags = local.common_tags
}

resource "azurerm_linux_virtual_machine" "main" {
    count               =  var.vm_count
    name                = "vm-${local.resource_suffix}-${count.index + 1}"
    location            = azurerm_resource_group.main.location
    resource_group_name = azurerm_resource_group.main.name
    size                = var.vm_size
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

    tags = local.common_tags
}

