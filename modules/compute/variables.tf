variable "project_name" {
  description = "The name of the project"
  type        = string
}

variable "team_name" {
  description = "The name of the team responsible for the project"
  type        = string
}

variable "environment" {
  description = "The environment for the project (e.g., dev, test, prod)"
  type        = string

    validation {
      condition     = contains(["dev", "staging", "prod"], lower(var.environment))
      error_message = "Invalid environment. Allowed values are: dev, staging, prod."
    }
}

variable "location" {
  description = "The Azure region where resources will be deployed"
  type        = string
  default     = "West US 2"
}

variable "vm_count" {
  description = "The number of virtual machines to create"
  type        = number
  default     = 1

   validation {
     condition     = var.vm_count >= 1 && var.vm_count <= 5
     error_message = "The number of virtual machines must be between 1 and 5."
   }
}

variable "vm_size" {
  description = "The size of the virtual machines"
  type        = string
  default     = "Standard_B1s"

}

variable "address_space" {
  description = "The address space for the virtual network"
  type        = list(string)
  
}

variable "subnet_address_prefix" {
  description = "The subnet address prefix for the virtual network"
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

variable "tags" {
  description = "A map of tags to assign to resources"
  type        = map(string)

}