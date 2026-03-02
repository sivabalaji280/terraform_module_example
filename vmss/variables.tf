variable "vmss_name" {
    description = "Name of the VM Scale Set"
    type        = string
    # default     = "example-vmss"  
}
variable "vmss_instance_count" {
    description = "Number of instances in the VM Scale Set"
    type        = number
    # default     = 2

}
variable "vmss_sku" {
    description = "SKU for the VM Scale Set"
    type        = string
    # default     = "Standard_B2s"
}
variable "location" {
    description = "Azure region for the resources"
    type        = string
    # default     = "East US"
}
variable "resource_group_name" {
    description = "Name of the resource group"
    type        = string
    # default     = "vmss-rg"
}
variable "source_image_id" {
    description = "ID of the source image for the VM Scale Set"
    type        = string
    # default     = "/subscriptions/466d5df9-dd5a-4a72-83cd-931aaf23c02f/resourceGroups/my-gallery-rg/providers/Microsoft.Compute/galleries/my-gallery/images/my-image-definition/versions/1.0.0"
}
variable "os_disk_storage_account_type" {
    description = "Storage account type for the OS disk"
    type        = string
    # default     = "Standard_LRS"
}
variable "network_interface_name" {
    description = "Name of the network interface"
    type        = string
    # default     = "vmss-nic"
}
variable "subnet_id" {
    description = "ID of the subnet for the VM Scale Set"
    type        = string
    # default     = ""  # This will be set from the main module
}
