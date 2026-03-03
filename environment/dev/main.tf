locals {
  env = basename(path.cwd)
  common_tags = merge(
    var.tags,
    {
      Environment = local.env
    }
  )
}

module "resource_group" {
  source    = "../../module/resource_group"
  rg_config = {for k, v in var.rg_config : k => v
    if v.deploy}
  env       = local.env
  prefix    = var.prefix
  tags      = local.common_tags
}
module "virtual_network" {
  depends_on  = [module.resource_group]
  source      = "../../module/virtual_network"
  vnet_config = {for k, v in var.vnet_config : k => v
    if v.deploy}
  env         = local.env
  prefix      = var.prefix
  tags        = local.common_tags
}
module "subnet" {
  depends_on    = [module.virtual_network]
  source        = "../../module/subnet"
  subnet_config = {for k, v in var.subnet_config : k => v
    if v.deploy}
  env           = local.env
  prefix        = var.prefix
}
module "public_ip" {
  depends_on       = [module.resource_group]
  source           = "../../module/public_ip"
  public_ip_config = {for k, v in var.public_ip_config : k => v
    if v.deploy}
  env              = local.env
  prefix           = var.prefix
}
module "network_interface" {
  depends_on               = [module.subnet, module.public_ip]
  source                   = "../../module/network_interface"
  network_interface_config = {for k, v in var.network_interface_config : k => v
    if v.deploy}
  env                      = local.env
  prefix                   = var.prefix
  tags                     = local.common_tags
}
module "nsg" {
  depends_on = [module.network_interface]
  source     = "../../module/nsg"
  nsg_config = {for k, v in var.nsg_config : k => v
    if v.deploy}
  env        = local.env
  prefix     = var.prefix
  tags       = local.common_tags
}
module "nsgassotiation_config" {
  depends_on            = [module.nsg, module.network_interface]
  source                = "../../module/nsgassociation"
  nsgassotiation_config = {for k, v in var.nsgassotiation_config : k => v
    if v.deploy}
  env                   = local.env
  prefix                = var.prefix
}
module "keyvault" {
  depends_on      = [module.subnet, module.public_ip]
  source          = "../../module/keyvault"
  keyvault_config = {for k, v in var.keyvault_config : k => v
    if v.deploy}
  env             = local.env
  prefix          = var.prefix
  tags            = local.common_tags
}
module "virtual_machine" {
  depends_on             = [module.network_interface, module.keyvault]
  source                 = "../../module/virtual_machine"
  virtual_machine_config = {for k, v in var.virtual_machine_config : k => v
    if v.deploy}
  prefix                 = var.prefix
  env                    = local.env
  tags                   = local.common_tags
}