output "load_balancers" {
  description = "The created Load Balancers."
  value       = azurerm_lb.lbs
}

output "backend_pools" {
  description = "The created Load Balancer backend address pools."
  value       = azurerm_lb_backend_address_pool.backend_pools
}
