resource "azurerm_virtual_network" "vnet" {
    name     = "${var.name_prefix}-vnet"
    location = var.location
    tags     = var.tags
    address_space         =  [var.vnet_address_space]
    resource_group_name   =   var.resource_group
}
resource "azurerm_subnet" "subnet" {
    name = "${var.name_prefix}-subnet"
    resource_group_name = var.resource_group
    virtual_network_name = azurerm_virtual_network.vnet.name
    address_prefixes = [ var.subnet_address_prefix ]

}