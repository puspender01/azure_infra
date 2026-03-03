data "azurerm_key_vault" "example" {
for_each = var.virtual_machine_config
  name                = "${var.prefix}-${var.env}-${each.value.keyvault_name}"
  resource_group_name = "${var.prefix}-${var.env}-${each.value.resource_group_name}"
}
data "azurerm_network_interface" "example" {
for_each = var.virtual_machine_config
  name = "${var.prefix}-${var.env}-${each.value.network_interface_name}"
  resource_group_name = "${var.prefix}-${var.env}-${each.value.resource_group_name}"
}