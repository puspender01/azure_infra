variable "nsg_config" { }
variable "env" {}
variable "prefix" {}
variable "tags" {}
resource "azurerm_network_security_group" "example" {
  for_each = var.nsg_config
  name                = "${var.prefix}-${var.env}-${each.value.name}"
  location            = each.value.location
  resource_group_name = "${var.prefix}-${var.env}-${each.value.resource_group_name}"

  security_rule {
    name                       = "test123"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = var.tags
}
