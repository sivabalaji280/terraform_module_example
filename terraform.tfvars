vmss_name = "simplevmss"
vmss_instance_count = 2
vmss_sku = "Standard_B2s"
location = "East US"
resource_group_name = "vmss-rg"
source_image_id = "/subscriptions/466d5df9-dd5a-4a72-83cd-931aaf23c02f/resourceGroups/my-gallery-rg/providers/Microsoft.Compute/galleries/my-gallery/images/my-image-definition/versions/1.0.0"
os_disk_storage_account_type = "Standard_LRS"
network_interface_name = "vmss-nic"