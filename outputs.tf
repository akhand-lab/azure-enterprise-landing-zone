output "root_management_group_id" {
  description = "Enterprise root Management Group ID."
  value       = azurerm_management_group.root.id
}

output "hub_vnet_id" {
  description = "Central Hub VNet Resource ID for spoke peering."
  value       = azurerm_virtual_network.hub.id
}

output "hub_firewall_private_ip" {
  description = "Private IP of the Hub Azure Firewall for spoke UDRs."
  value       = azurerm_firewall.hub.ip_configuration[0].private_ip_address
}

output "log_analytics_workspace_id" {
  description = "Central Log Analytics Workspace Resource ID."
  value       = azurerm_log_analytics_workspace.central.id
}

output "private_dns_zone_ids" {
  description = "Map of Private DNS Zone names to IDs."
  value       = { for k, z in azurerm_private_dns_zone.this : k => z.id }
}
