output "resource_group_name" {
  description = "Name of the resource group"
  value       = azurerm_resource_group.main.name
}

output "storage_account_name" {
  description = "Name of the storage account"
  value       = azurerm_storage_account.main.name
}

output "blob_endpoint" {
  description = "Name of the blob endpont"
  value       = azurerm_storage_account.main.primary_blob_endpoint
}

output "subnet_ids" {
  description = "Map of subnet name to subnet ID"
  value       = { for k, s in azurerm_subnet.main : k => s.id }
}

output "frontend_public_ip" {
  description = "Public IP of the frontend VM"
  value       = azurerm_public_ip.frontend.ip_address
}