# Local variables for Dev Environment
resource_group_name = "rg-cloud-infra-dev123"
location            = "centralindia"

# Networking Variables
vnet_name               = "vnet-dev-01"
vnet_address_space      = ["10.0.0.0/16"]
subnet_name             = "snet-dev-01"
subnet_address_prefixes = ["10.0.1.0/24"]
subnet2_name             = "snet-dev-02"
subnet2_address_prefixes = ["10.0.2.0/24"]
