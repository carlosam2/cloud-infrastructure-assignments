output "public_ip" {
  description = "The public IP address of the VM"
  value       = module.vm-setup.public_ip
}

output "instance_id" {
  description = "The ID of the created VM"
  value       = module.vm-setup.instance_id
}
