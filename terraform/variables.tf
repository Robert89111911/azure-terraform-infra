variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "eastus"
}

variable "project" {
  description = "Project name, used in resource names and tags"
  type        = string
  default     = "azure-terraform-lab"
}

variable "environment" {
  description = "Environment name, used in tags (lab, dev, prod)"
  type        = string
  default     = "lab"
}

variable "storage_account_name" {
  description = "Globally unique storage account name (3-24 chars)"
  type        = string

  validation {
    condition     = length(var.storage_account_name) >= 3 && length(var.storage_account_name) <= 24
    error_message = "Storage account name must be between 3 and 24 characters."
  }
}

variable "vnet_address_space" {
  description = "Address space of the virtual network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnets" {
  description = "Map of subnet name to address prefix"
  type        = map(string)
  default = {
    frontend = "10.0.1.0/24"
    backend  = "10.0.2.0/24"
  }
}

variable "admin_ip_cidr" {
  description = "Your public IP in CIDR form, allowed to SSH (e.g. 203.0.113.10/32)"
  type        = string
}

variable "vm_size" {
  description = "VM size"
  type        = string
  default     = "Standard_D2s_v4"
}

variable "admin_username" {
  description = "Admin username for the VM"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key"
  type        = string
  default     = "~/.ssh/azure_lab.pub"
}

variable "web_vm_count" {
  description = "Number of web VMs behaind the LB"
  type        = number
  default     = 2
}