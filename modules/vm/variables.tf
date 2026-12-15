variable "name" {
  type        = string
  description = "Name used for the virtual machine and related resources"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group containing the virtual machine"
}

variable "location" {
  type        = string
  description = "Azure region for the virtual machine resources"
}

variable "subnet_id" {
  type        = string
  description = "ID of the subnet for the virtual machine network interface"
}

variable "vm_size" {
  type        = string
  description = "Azure VM size"
}

variable "admin_username" {
  type        = string
  description = "Linux administrator username"
}

variable "admin_password" {
  type        = string
  description = "Linux administrator password"
  sensitive   = true
}

variable "tags" {
  type        = map(string)
  description = "A map of tags to assign to the resource group"
  default     = { environment = "dev", platform_course = "devenv", owner = "sreehari" }
}