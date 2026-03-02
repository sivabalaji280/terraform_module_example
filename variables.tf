variable "vmss_name" {
  description = "Name of the VM Scale Set"
  type        = string
}
variable "vmss_instance_count" {
  description = "Number of instances in the VM Scale Set"
  type        = number
}
variable "vmss_sku" {
  description = "SKU for the VM Scale Set"
  type        = string
}
variable "location" {
  description = "Azure region for the resources"
  type        = string
}
variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}
variable "source_image_id" {
  description = "ID of the source image for the VM Scale Set"
  type        = string
}
variable "os_disk_storage_account_type" {
  description = "Storage account type for the OS disk"
  type        = string
}
variable "network_interface_name" {
  description = "Name of the network interface"
  type        = string
}
