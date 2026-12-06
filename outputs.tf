output "vm_public_ip" {
  value = module.compute.vm_public_ip
}

output "db_password" {
  value     = module.database.db_password
  sensitive = true
}

output "db_connect_command" {
  value = module.database.db_connect_command
}