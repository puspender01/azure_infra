data "azurerm_subnet" "example" {
    for_each = var.network_interface_config
  name                 = "${var.prefix}-${var.env}-${each.value.subnet_name}"
  virtual_network_name = "${var.prefix}-${var.env}-${each.value.virtual_network_name}"
  resource_group_name  = "${var.prefix}-${var.env}-${each.value.resource_group_name}"
}
data "azurerm_public_ip" "example" {
    for_each = var.network_interface_config
  name                = "${var.prefix}-${var.env}-${each.value.public_ip_name}"
  resource_group_name = "${var.prefix}-${var.env}-${each.value.resource_group_name}"
}