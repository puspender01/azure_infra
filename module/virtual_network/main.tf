variable "vnet_config" {}
variable  "prefix"{}
variable "env" {}
variable "tags" {}
resource "azurerm_virtual_network" "example" {
  for_each = var.vnet_config
  name     = "${var.prefix}-${var.env}-${each.value.name}"
  location            = each.value.location
  resource_group_name = "${var.prefix}-${var.env}-${each.value.resource_group_name}"
  address_space       = each.value.address_space
  dns_servers         = each.value.dns_servers
  tags                = var.tags
  
}