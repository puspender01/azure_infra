variable "public_ip_config" {}
variable  "prefix"{}
variable "env" {}
resource "azurerm_public_ip" "example" {
  for_each = var.public_ip_config
  name                = "${var.prefix}-${var.env}-${each.value.name}"
  resource_group_name = "${var.prefix}-${var.env}-${each.value.resource_group_name}"
  location            = each.value.location
  allocation_method   = each.value.allocation_method

}