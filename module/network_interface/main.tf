variable "network_interface_config" {
  
}
variable  "prefix"{}
variable "env" {}
variable "tags" {}
resource "azurerm_network_interface" "example" {
  for_each = var.network_interface_config
  name                = "${var.prefix}-${var.env}-${each.value.name}"
  location            = each.value.location
  resource_group_name = "${var.prefix}-${var.env}-${each.value.resource_group_name}"
tags = var.tags
  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.example[each.key].id
    private_ip_address_allocation = each.value.private_ip_address_allocation
  public_ip_address_id = try(data.azurerm_public_ip.example[each.key].id, null) 
  }
}