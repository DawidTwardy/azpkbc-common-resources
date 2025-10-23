output "resource_group_id" {
  description = "Name of used resource group"
  value       = azurerm_resource_group.boilerplate.id
}

output "subscription_id" {
  description = "The ID of the current subscription"
  value       = data.azurerm_subscription.current.subscription_id
}
