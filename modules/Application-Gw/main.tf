resource "azurerm_public_ip" "appgw_pip" {
  name = var.app_gw_pip_name
  resource_group_name = var.rg_name
  location = var.location
  allocation_method = "Static"
  sku = "Standard"
}

resource "azurerm_application_gateway" "appgw" {
  name = var.appgw_name
  resource_group_name = var.rg_name
  location = var.location
  sku {
    name = "Standard_v2"
    tier = "Standard_v2"
    capacity = 1
  }

  gateway_ip_configuration {
    name = "appgw-config"
    subnet_id = var.appgw_subnet_id
  }

  frontend_port {
    name = "appgw-Http-port"
    port = 80
  }
  # 1. KEEP the Public Frontend (Required by Azure for v2 SKU)
  frontend_ip_configuration {
    name = "appgw_public_frontend"
    public_ip_address_id = azurerm_public_ip.appgw_pip.id
  }
  # This makes the AppGW reachable PRIVATELY by the Firewall
 # 2. ADD: The Private IP with a DIFFERENT name
  frontend_ip_configuration {
    name                          = "appgw_frontendIp" # New unique name
    subnet_id                     = var.appgw_subnet_id
    private_ip_address_allocation = "Static"
    private_ip_address            = "10.10.2.10" 
  }
  backend_address_pool {
    name = "backend-address-pool"
    ip_addresses = [var.web_vm_private_ip]
  }
  ssl_policy {
    policy_type = "Predefined"
    policy_name = "AppGwSslPolicy20220101" # This uses TLS 1.2
  }
  backend_http_settings {
    name = "Appgw-Backend-http"
    port = 80
    protocol = "Http"
    cookie_based_affinity = "Disabled"
    request_timeout = 60
  }

  http_listener {
    name = "htttp-listener"
    frontend_ip_configuration_name = "appgw_frontendIp"
    frontend_port_name = "appgw-Http-port"
    protocol = "Http"
  }
  request_routing_rule {
    name = "Http-Rule"
    http_listener_name = "htttp-listener"
    backend_address_pool_name = "backend-address-pool"
    backend_http_settings_name = "Appgw-Backend-http"
    rule_type = "Basic"
    priority = 124
  }
}