resource "azurerm_resource_group" "rg" {
  name     = "vmss-rg"
  location = "East US"
}

resource "azurerm_virtual_network" "vnet" {
  name                = "vmss-vnet"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}

resource "azurerm_subnet" "subnet" {
  name                 = "vmss-subnet"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}

module "vmss" {
  source                       = "./vmss"
  vmss_name                    = "example-vmss"
  location                     = azurerm_resource_group.rg.location
  resource_group_name          = azurerm_resource_group.rg.name
  vmss_sku                     = "Standard_B2s"
  vmss_instance_count          = 2
  source_image_id              = "/subscriptions/466d5df9-dd5a-4a72-83cd-931aaf23c02f/resourceGroups/my-gallery-rg/providers/Microsoft.Compute/galleries/my-gallery/images/my-image-definition/versions/1.0.0"
  os_disk_storage_account_type = "Standard_LRS"
  network_interface_name       = "vmss-nic"
  subnet_id                    = azurerm_subnet.subnet.id

}