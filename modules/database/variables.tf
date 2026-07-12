variable "project_name" {
  description = "The name of the project"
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

variable "admin_username" {
  description = "The admin username for the database"
  type        = string
  default     = "sqladmin"
}

variable "admin_password" {
  description = "The admin password for the database"
  type        = string
  sensitive   = true
}

variable "database_sku" {
  description = "The SKU (Stock Keeping Unit) for the database"
  type        = string
  default     = "Basic"
}

variable "tags" {
  description = "A map of tags to assign to the database resources"
  type        = map(string)
  default     = { }
}
