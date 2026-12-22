subscription_id      = "1c6f3799-916a-4005-af4d-e26508f763a0"
resource_group_name  = "rg_5y7ph9kx_1ba9a913-2e75-4c74-8613-0a9484849583"
storage_account_name = "cmtr5y7ph9kxsa1797937096"
virtual_network_name = "cmtr-5y7ph9kx-mod3-vnet"

address_space = ["10.0.0.0/16"]

subnets = {
  frontend = {
    name             = "frontend"
    address_prefixes = ["10.0.1.0/24"]
  }

  backend = {
    name             = "backend"
    address_prefixes = ["10.0.2.0/24"]
  }
}

tags = {
  Creator = "shokhrukhmirzo_usmonov@student.itpu.uz"
}
