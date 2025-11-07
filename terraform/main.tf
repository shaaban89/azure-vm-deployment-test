variable "resource_group_name" { default = "rg-demo-terraform" }
variable "location" { default = "eastus" }
variable "vm_name" { default = "demo-vm" }
variable "admin_username" { default = "azureuser" }
variable "ssh_public_key_path" { default = "~/.ssh/id_rsa.pub" }


resource "azurerm_resource_group" "rg" {
  name = var.resource_group_name
  location = var.location
}


resource "azurerm_virtual_network" "vnet" {
  name = "vnet-${var.vm_name}"
  address_space = ["10.0.0.0/16"]
  location = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}
