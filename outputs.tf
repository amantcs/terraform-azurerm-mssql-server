output "server_id" {
  description = "The ID of the MSSQL Server."
  value       = azurerm_mssql_server.this.id
}

output "server_fqdn" {
  description = "The fully qualified domain name of the Azure SQL Server."
  value       = azurerm_mssql_server.this.fully_qualified_domain_name
}

output "database_id" {
  description = "The ID of the MSSQL Database."
  value       = azurerm_mssql_database.this.id
}
