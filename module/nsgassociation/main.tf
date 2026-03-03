variable "nsgassotiation_config" {}
variable "env" {}
variable "prefix" {}
data "azurerm_network_interface" "example" {
    for_each = var.nsgassotiation_config
  name                = "${var.prefix}-${var.env}-${each.value.network_interface_name}"
  resource_group_name = "${var.prefix}-${var.env}-${each.value.resource_group_name}"
}
data "azurerm_network_security_group" "example" {
    for_each = var.nsgassotiation_config
  name                = "${var.prefix}-${var.env}-${each.value.network_security_group_name}"
  resource_group_name = "${var.prefix}-${var.env}-${each.value.resource_group_name}"
}
resource "azurerm_network_interface_security_group_association" "example" {
for_each = var.nsgassotiation_config
  network_interface_id      = data.azurerm_network_interface.example[each.key].id
  network_security_group_id = data.azurerm_network_security_group.example[each.key].id
}