resource "azurerm_public_ip" "firewall_pip" {
  name = var.firewall_Public_ip
  resource_group_name = var.rg_name
  location = var.location
  allocation_method = "Static"
  sku = "Standard"
}

resource "azurerm_firewall_policy" "firewall_policy" {
  name = "Firewall-Policy"
  resource_group_name = var.rg_name
  location = var.location
  sku = "Standard"
}

resource "azurerm_firewall" "firewall" {
  name = var.firewall_name
  resource_group_name = var.rg_name
  location = var.location
  sku_name ="AZFW_VNet"
  sku_tier = "Standard"

  ip_configuration {
    name = "Firewall-ip-config"
    public_ip_address_id = azurerm_public_ip.firewall_pip.id
    subnet_id = var.firewall_subnet_id
  }
}

resource "azurerm_firewall_policy_rule_collection_group" "dnat_group" {
  name               = "dnat-rule-collection"
  firewall_policy_id = azurerm_firewall_policy.firewall_policy.id
  priority           = 100

  nat_rule_collection {
    name     = "inbound-web"
    priority = 110
    action   = "Dnat"
    rule {
      name                = "Allow-appgw"
      protocols           = ["TCP"]
      source_addresses    = ["*"]
      # Use .ip_address (singular) and wrap in [ ]
      destination_address = azurerm_public_ip.firewall_pip.ip_address
      destination_ports     = ["80"]
      # No brackets here; it must be a single string
      translated_address    = var.app_gw_private_ip 
      translated_port       = "80"
    }
  }
}