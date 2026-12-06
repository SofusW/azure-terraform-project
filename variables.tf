variable "location" {
  description = "Region where resources is deployed to"
  type        = string
  default     = "swedencentral"

  validation {

    condition     = contains(["swedencentral"], var.location)
    error_message = "Region must be swedencentral"

  }

}

variable "vm_size" {
  description = "Size of the virtual machine"
  type        = string
  default     = "Standard_B2ts_v2"
}

variable "admin_username" {
  description = "Admin username for SSH access"
  type        = string
  default     = "azureuser"
}

variable "db_admin_username" {
  description = "Administrator username for the PostgreSQL server"
  type        = string
  default     = "psqladmin"
}

variable "ssh_public_key" {
  description = "SSH public key for VM access"
  type        = string
  default     = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl ci-dummy-key"
}