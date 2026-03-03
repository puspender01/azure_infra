variable "virtual_machine_config" {}
variable "prefix" {}
variable "env" {}
variable "tags" {}
resource "random_password" "vm_password" {
   for_each = var.virtual_machine_config
  length           = 16
  special          = true
  override_special = "!@"
}

resource "azurerm_key_vault_secret" "vm_password" {
  for_each = var.virtual_machine_config
  name         = "${var.prefix}-${var.env}-${each.value.name}-password"
  value        = random_password.vm_password[each.key].result
  key_vault_id = data.azurerm_key_vault.example[each.key].id
}

resource "azurerm_virtual_machine" "main" {
    for_each = var.virtual_machine_config
  name                  = "${var.prefix}-${var.env}-${each.value.name}"
  location              = each.value.location
  resource_group_name   = "${var.prefix}-${var.env}-${each.value.resource_group_name}"
  network_interface_ids = [data.azurerm_network_interface.example[each.key].id]
  vm_size               = each.value.vm_size

  # Uncomment this line to delete the OS disk automatically when deleting the VM
  delete_os_disk_on_termination = true

  # Uncomment this line to delete the data disks automatically when deleting the VM
  delete_data_disks_on_termination = true

  storage_image_reference {
    publisher = each.value.publisher
    offer     = each.value.offer
    sku       = each.value.sku
    version   = each.value.version
  }
  storage_os_disk {
    name              = "${var.prefix}-${var.env}-${each.value.os_disk_name}"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = each.value.managed_disk_type
  }
  os_profile {
    computer_name  = "${var.prefix}-${var.env}-${each.value.computer_name}"
    admin_username = each.value.admin_username
    admin_password = random_password.vm_password[each.key].result
  }
  os_profile_linux_config {
    disable_password_authentication = each.value.disable_password_authentication
  }
  tags = var.tags
}