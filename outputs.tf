output "resource_group_name" {
  value       = module.compute.resource_group_name
  description = "The name of the resource group"
}   

output "virtual_network_id" {
  value       = module.compute.virtual_network_id
  description = "The ID of the virtual network"
}
