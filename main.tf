terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
 

}

# "/subscriptions/466d5df9-dd5a-4a72-83cd-931aaf23c02f/resourceGroups/my-gallery-rg/providers/Microsoft.Compute/galleries/my-gallery/images/my-image-definition/versions/1.0.0"
