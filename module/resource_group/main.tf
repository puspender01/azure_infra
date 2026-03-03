variable "rg_config" {}
variable  "prefix"{}
variable "env" {}
variable "tags" {}
resource "azurerm_resource_group" "ResourceGroup" {
    for_each = var.rg_config
    name     = "${var.prefix}-${var.env}-${each.value.name}"
  location = each.value.location
  tags     = var.tags
  
}