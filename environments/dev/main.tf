module "resource_group" {
  source              = "../../modules/resource_group"
  resource_group_name = var.resource_group_name
  location            = var.location
  tags = {
    Environment = "Dev"
    Project     = "Cloud-Infra"
    ManagedBy   = "Terraform"
  }
}

module "vnet" {
  source              = "../../modules/vnet"
  vnet_name           = var.vnet_name
  location            = var.location
  resource_group_name = module.resource_group.resource_group_name
  address_space       = var.vnet_address_space
  tags = {
    Environment = "Dev"
  }

  depends_on = [module.resource_group]
}

module "subnet" {
  source              = "../../modules/subnet"
  subnet_name         = var.subnet_name
  resource_group_name = module.resource_group.resource_group_name
  vnet_name           = module.vnet.vnet_name
  address_prefixes    = var.subnet_address_prefixes

  depends_on = [module.vnet]
}

module "subnet2" {
  source              = "../../modules/subnet"
  subnet_name         = var.subnet2_name
  resource_group_name = module.resource_group.resource_group_name
  vnet_name           = module.vnet.vnet_name
  address_prefixes    = var.subnet2_address_prefixes

  depends_on = [module.vnet]
}

