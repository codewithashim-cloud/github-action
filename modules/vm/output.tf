output "private_ip_address" {
  description = "Private IP address assigned to the VM network interface"
  value       = azurerm_network_interface.platform_nic1.private_ip_address
}
