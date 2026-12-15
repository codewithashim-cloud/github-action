# variable "location" {
#     type = string
#     description = "Azure resource location"
#     default = "East US"
# }

# variable "rg_name" {
#     type = string
#     description = "RG name"
# }


variable "location" {
  type        = string
  description = "Azure resource location"
  default     = "East US"
}

variable "prefix" {
  type        = string
  description = "Prefix for resource names"
  default     = "platform"
}

variable "tags" {
  type        = map(string)
  description = "A map of tags to assign to the resource group"
  default     = { environment = "dev", platform_course = "devenv", owner = "sreehari" }
}

variable "vm_size" {
  type        = string
  description = "Size of the virtual machine"
  default     = "Standard_D2als_v6"
}

variable "admin_username" {
  type        = string
  description = "Admin username for the virtual machine"
  default     = "testadmin"
}

variable "admin_password" {
  type        = string
  description = "Admin password for the virtual machine"
  sensitive   = true
  default     = "Test@1234"
}
