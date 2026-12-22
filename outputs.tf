output "vm_public_ip" {
  description = "Public IP address of the Linux virtual machine"
  value       = azurerm_public_ip.main.ip_address
}

output "vm_fqdn" {
  description = "Fully qualified domain name of the Linux virtual machine"
  value       = azurerm_public_ip.main.fqdn
}
