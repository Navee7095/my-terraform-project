output "app_vm_private_ip" {
  value = module.compute.app_vm_private_ip
}

output "db_vm_private_ip" {
  value = module.compute.db_vm_private_ip
}

output "key_vault_uri" {
  value = module.security.key_vault_uri
}
