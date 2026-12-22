variable "subscription_id" {
  description = "Azure subscription ID (defaults to the active subscription)"
  type        = string
  default     = null
}

variable "resource_group_name" {
  description = "Existing Azure resource group name"
  type        = string
}

variable "storage_account_name" {
  description = "Azure storage account name"
  type        = string
}

variable "virtual_network_name" {
  description = "Azure virtual network name"
  type        = string
}

variable "address_space" {
  description = "Virtual network address space"
  type        = list(string)
}

variable "subnets" {
  description = "Virtual network subnet configuration"
  type = map(object({
    name             = string
    address_prefixes = list(string)
  }))
}

variable "tags" {
  description = "Tags applied to Azure resources"
  type        = map(string)
}
