variable "team_name" {
  type        = string
  default     = "team1"
  description = "The name of the Azure team."
}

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
  type        = list(string)
  default     = ["10.0.0.0/24"]
  description = "The address prefix for the Azure subnet."
}

variable "vm_size" {
  type    = string
  default = "Standard_B1s"
}

variable "vm_count" {
  type    = number
  default = 1
}

# Database configuration
variable "database_password" {
  description = "The password for the database administrator."
  type        = string
  sensitive   = true
  default     = "P@ssw0rd1234"
}

variable "database_sku" {
  description = "The SKU for the database."
  type        = string
  default     = "Basic"
}

# Web App configuration
variable "app_service_sku" {
  description = "The SKU for the App Service plan."
  type        = string
  default     = "B1"
}