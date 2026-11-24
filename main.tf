resource "azurerm_lb" "lbs" {
  for_each            = var.load_balancers
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  sku                 = lookup(each.value, "sku", "Standard")

  frontend_ip_configuration {
    name                 = lookup(each.value, "frontend_ip_name", "LoadBalancerFrontEnd")
    public_ip_address_id = lookup(each.value, "public_ip_address_id", null)
    subnet_id            = lookup(each.value, "subnet_id", null)
  }

  tags = lookup(each.value, "tags", {})
}

resource "azurerm_lb_backend_address_pool" "backend_pools" {
  for_each        = { for k, v in var.load_balancers : k => v if lookup(v, "backend_pool_name", null) != null }
  loadbalancer_id = azurerm_lb.lbs[each.key].id
  name            = each.value.backend_pool_name
}

resource "azurerm_lb_probe" "probes" {
  for_each        = { for k, v in var.load_balancers : k => v if lookup(v, "probe_port", null) != null }
  loadbalancer_id = azurerm_lb.lbs[each.key].id
  name            = lookup(each.value, "probe_name", "health-probe")
  port            = each.value.probe_port
  protocol        = lookup(each.value, "probe_protocol", "Tcp")
}
