variable "subnet_config" {}
variable  "prefix"{}
variable "env" {}

resource "azurerm_subnet" "example" {
    for_each = var.subnet_config
  name                 = "${var.prefix}-${var.env}-${each.value.name}"
  resource_group_name  = "${var.prefix}-${var.env}-${each.value.resource_group_name}"
  virtual_network_name = "${var.prefix}-${var.env}-${each.value.virtual_network_name}"
  address_prefixes     = each.value.address_prefixes
}
