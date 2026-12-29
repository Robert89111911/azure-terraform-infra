module "web" {
  count  = var.web_vm_count
  source = "./modules/vm"

  name                = "vm-web-${count.index + 1}"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  subnet_id           = azurerm_subnet.main["frontend"].id
  vm_size             = var.vm_size
  admin_username      = var.admin_username
  ssh_public_key      = file(pathexpand(var.ssh_public_key_path))
  custom_data         = filebase64("${path.module}/cloud-init.yaml")
  attach_to_lb        = true
  backend_pool_id     = azurerm_lb_backend_address_pool.web.id
  nat_rule_id         = azurerm_lb_nat_rule.ssh[count.index].id
  tags                = local.common_tags

  depends_on = [azurerm_lb_outbound_rule.web]
}

moved {
  from = azurerm_network_interface.web[0]
  to   = module.web[0].azurerm_network_interface.this
}
moved {
  from = azurerm_network_interface.web[1]
  to   = module.web[1].azurerm_network_interface.this
}
moved {
  from = azurerm_linux_virtual_machine.web[0]
  to   = module.web[0].azurerm_linux_virtual_machine.this
}
moved {
  from = azurerm_linux_virtual_machine.web[1]
  to   = module.web[1].azurerm_linux_virtual_machine.this
}
moved {
  from = azurerm_network_interface_backend_address_pool_association.web[0]
  to   = module.web[0].azurerm_network_interface_backend_address_pool_association.this[0]
}
moved {
  from = azurerm_network_interface_backend_address_pool_association.web[1]
  to   = module.web[1].azurerm_network_interface_backend_address_pool_association.this[0]
}
moved {
  from = azurerm_network_interface_nat_rule_association.ssh[0]
  to   = module.web[0].azurerm_network_interface_nat_rule_association.this[0]
}
moved {
  from = azurerm_network_interface_nat_rule_association.ssh[1]
  to   = module.web[1].azurerm_network_interface_nat_rule_association.this[0]
}