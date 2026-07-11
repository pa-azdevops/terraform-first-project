output "resource_group_name" {
  value       = azurerm_resource_group.main.name
  
  description = "The name of the resource group"
  
}

output "virtual_network_id" {
  value       = azurerm_virtual_network.main.id
  description = "The ID of the virtual network"
}

output "vm_ids" {
  value       = azurerm_linux_virtual_machine.main[*].id
  description = "The IDs of the virtual machines"
}  
