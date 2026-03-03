variable "keyvault_config" { }
variable "prefix" {}
variable "env" {}
variable "tags" {} 

resource "azurerm_key_vault" "example" {
  for_each = var.keyvault_config
  name                        = "${var.prefix}-${var.env}-${each.value.name}"
  location                    = each.value.location
  resource_group_name         = "${var.prefix}-${var.env}-${each.value.resource_group_name}"
  enabled_for_disk_encryption = true
  tenant_id                   = data.azurerm_client_config.current.tenant_id
  soft_delete_retention_days  = 7
  purge_protection_enabled    = false

  sku_name = "standard"

  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id

    key_permissions = [
      "Get",
      "List",
    ]

    secret_permissions = [
      "Get",
      "Set",
      "List",
    ]

    storage_permissions = [
      "Get",
    ]
  }
}

