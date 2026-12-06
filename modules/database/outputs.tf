output "db_password" {
  value     = random_password.db_password.result
  sensitive = true
}

output "db_connect_command" {
  value = "psql \"host=${azurerm_postgresql_flexible_server.db.fqdn} port=5432 dbname=${azurerm_postgresql_flexible_server_database.app_db.name} user=${azurerm_postgresql_flexible_server.db.administrator_login} sslmode=require\""
}
