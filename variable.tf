variable "location" {
  type        = string
  default     = "EastUS"
  description = "Azure region"
}

variable "resource_group_name" {
  type        = string
  description = "Resource Group Name"
}

variable "prefix" {
  type        = string
  description = "Prefix for resources"
}

variable "admin_username" {
  type        = string
  default     = "azureuser"
}

variable "admin_public_key" {
  type        = string
  description = "SSH public key for VM login"
}
