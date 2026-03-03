variable "tags" {
  description = "Common tags for all resources"
  type        = map(string)
  default     = { owner = "puspender", Application = "jioapp", CreatedBy = "Terraform", ManagedBy = "AzureDevOps", CostCenter = "CC1234", Project = "Jio-Infra" }

}
variable "prefix" {
  description = "Prefix for resource names"
  type        = string
  default     = "prefixnotdefined"
}
variable "env" {
  description = "env name taken from folder name"
  type        = string
  default     = "notrequired"
}

variable "rg_config" {
  description = "Azure Resource Groups configuration"
  type = map(object({
    deploy   = bool
    name     = string
    location = string
  }))
  default = {
    rg1 = {

      deploy   = false
      name     = "value9"
      location = "west europe"
    }
  }
}

variable "vnet_config" {
  description = "Virtual Network configuration"
  type = map(object({
    deploy              = bool
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    dns_servers         = list(string)
  }))
}
variable "subnet_config" {
  description = "Virtual Network configuration"
  type = map(object({
    deploy              = bool
    name                = string
    resource_group_name = string
    address_prefixes    = list(string)
  virtual_network_name = string }))

}
variable "public_ip_config" {
  description = "Public IP configuration"
  type = map(object({
    deploy              = bool
    name                = string
    resource_group_name = string
    location            = string
    allocation_method   = string
  }))

}
variable "network_interface_config" {
  description = "Network Interface configuration"
  type = map(object({
    deploy                        = bool
    name                          = string
    resource_group_name           = string
    virtual_network_name          = string
    subnet_name                   = string
    public_ip_name                = string
    location                      = string
    private_ip_address_allocation = string
  }))

}
variable "nsg_config" {
  description = "Network Security Group configuration"
  type = map(object({
    deploy                 = bool
    name                   = string
    location               = string
    resource_group_name    = string
    network_interface_name = string
  }))

}
variable "nsgassotiation_config" {
  description = "NSG Association configuration"
  type = map(object({
    deploy                      = bool
    network_interface_name      = string
    network_security_group_name = string
    resource_group_name         = string
  }))

}
variable "keyvault_config" {
  description = "Key Vault configuration"
  type = map(object({
    deploy               = bool
    name                 = string
    location             = string
    resource_group_name  = string
    virtual_machine_name = string
  }))
}
variable "virtual_machine_config" {
  description = "Virtual Machine configuration"
  type = map(object({
    deploy                          = bool
    name                            = string
    location                        = string
    resource_group_name             = string
    network_interface_name          = string
    os_disk_name                    = string
    pc_name                         = string
    vm_size                         = string
    publisher                       = string
    offer                           = string
    sku                             = string
    version                         = string
    managed_disk_type               = string
    admin_username                  = string
    disable_password_authentication = bool
    keyvault_name                   = string
    computer_name                   = string
  }))

}

