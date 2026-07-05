variable "location" {
  type        = string
  default     = "West US 2"
  description = "The Azure location where resources will be created."
}

variable "environment" {
  type        = string
  default     = "dev"
  description = "The environment for the resources (e.g., dev, test, prod)."
}

variable "resource_group_name" {
  type        = string
  default     = "rg-terraform-demo"
  description = "The name of the Azure resource group."
}

variable "tags" {
  type        = map(string)
  default     = {
     managed_by = "terraform"
     cost_center = "engineering"
     owner       = "dev-team"
  }
  description = "A map of tags to assign to resources."
}

variable "virtual_network_name" {
  type        = string
  default     = "vnet"
  description = "The name of the Azure virtual network."
}

variable "address_space" {
  type        = list(string)
  default     = ["10.0.0.0/24"]
    description = "The address space for the Azure virtual network."
}

variable "subnet_address_prefix" {
  type        = string
  default     = "10.0.0.0/24"
  description = "The address prefix for the Azure subnet."
}

variable "project_name" {
  type        = string
  default     = "terraform-demo"
  description = "The name of the Azure project."
}