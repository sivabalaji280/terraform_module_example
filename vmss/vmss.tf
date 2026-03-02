

resource "azurerm_linux_virtual_machine_scale_set" "vmss" {
  name                = var.vmss_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = var.vmss_sku
  instances           = var.vmss_instance_count

  admin_username = "myadminuser"
  admin_password = "P@ssw0rd1234!"   

  disable_password_authentication = false

  source_image_id = var.source_image_id

  os_disk {
    storage_account_type = var.os_disk_storage_account_type
    caching              = "ReadWrite"
  }

  network_interface {
    name    = var.network_interface_name
    primary = true

    ip_configuration {
      name      = "internal"
      primary   = true
      subnet_id = var.subnet_id
    }
  }

  upgrade_mode = "Manual"
}