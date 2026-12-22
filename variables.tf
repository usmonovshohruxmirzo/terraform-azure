variable "resource_group_name" {
  description = "Name of the existing Azure resource group"
  type        = string
}

variable "tags" {
  description = "Tags applied to Azure resources"
  type        = map(string)
}

variable "vnet_name" {
  description = "Name of the Azure virtual network"
  type        = string
}

variable "vnet_address_space" {
  description = "Address space of the Azure virtual network"
  type        = list(string)
}

variable "subnet_name" {
  description = "Name of the Azure subnet"
  type        = string
}

variable "subnet_address_prefixes" {
  description = "Address prefixes of the Azure subnet"
  type        = list(string)
}

variable "public_ip_name" {
  description = "Name of the Azure public IP address"
  type        = string
}

variable "domain_name_label" {
  description = "DNS name label for the Azure public IP address"
  type        = string
}

variable "nsg_name" {
  description = "Name of the Azure network security group"
  type        = string
}

variable "nsg_rule_http" {
  description = "Name of the inbound HTTP network security rule"
  type        = string
}

variable "nsg_rule_ssh" {
  description = "Name of the inbound SSH network security rule"
  type        = string
}

variable "allowed_source_ip_addresses" {
  description = "Public IP addresses allowed to access the virtual machine over HTTP and SSH"
  type        = list(string)
}

variable "nic_name" {
  description = "Name of the Azure network interface"
  type        = string
}

variable "nic_ip_configuration_name" {
  description = "Name of the network interface IP configuration"
  type        = string
}

variable "vm_name" {
  description = "Name of the Azure Linux virtual machine"
  type        = string
}

variable "vm_size" {
  description = "SKU size of the Azure Linux virtual machine"
  type        = string
}

variable "vm_os_offer" {
  description = "Ubuntu image offer for the virtual machine"
  type        = string
}

variable "vm_os_sku" {
  description = "Ubuntu image SKU for the virtual machine"
  type        = string
}

variable "vm_os_version" {
  description = "Version of the Ubuntu image for the virtual machine"
  type        = string
}

variable "admin_username" {
  description = "Administrator username for the Linux virtual machine"
  type        = string
}

variable "vm_password" {
  description = "Administrator password for the Linux virtual machine"
  type        = string
  sensitive   = true
}
