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

variable "app_service_sku" {
  description = "The SKU for the App Service"
  type        = string
  default     = "F1"
}

variable "database_connection_string" {
  description = "The connection string for the database"
  type        = string
  sensitive   = true
  default     = ""
}

variable "tags" {
  description = "A map of tags to assign to the App Service resources"
  type        = map(string)
  default     = { }
}