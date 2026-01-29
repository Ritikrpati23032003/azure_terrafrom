output "public_ips" {
  value = azurerm_public_ip.vm_ip[*].ip_address
}

output "db_endpoint" {
  value = azurerm_mysql_flexible_server.db.fqdn
}
