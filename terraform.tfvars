resource_group_name = "rg_5y7ph9kx_252bcad2-0cb1-43e0-8cf4-ea3262fb129f"

tags = {
  Creator = "shokhrukhmirzo_usmonov@student.itpu.uz"
}

vnet_name          = "cmtr-5y7ph9kx-mod4-vnet"
vnet_address_space = ["10.0.0.0/16"]

subnet_name             = "frontend"
subnet_address_prefixes = ["10.0.1.0/24"]

public_ip_name    = "cmtr-5y7ph9kx-mod4-pip"
domain_name_label = "cmtr-5y7ph9kx-mod4-nginx"

nsg_name      = "cmtr-5y7ph9kx-mod4-nsg"
nsg_rule_http = "AllowHTTP"
nsg_rule_ssh  = "AllowSSH"

allowed_source_ip_addresses = [
  "84.54.73.216",
  "18.153.146.156",
]

nic_name                  = "cmtr-5y7ph9kx-mod4-nic"
nic_ip_configuration_name = "internal"

vm_name       = "cmtr-5y7ph9kx-mod4-vm"
vm_size       = "Standard_D2s_v3"
vm_os_offer   = "ubuntu-24_04-lts"
vm_os_sku     = "server"
vm_os_version = "latest"

admin_username = "azureuser"
