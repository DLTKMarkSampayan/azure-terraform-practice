variable "workload_rg_name" {
  type        = string
  description = "Existing resource group where Terraform-managed resources live."
  default     = "rg-tf-practice"
}

variable "location" {
  type        = string
  description = "Azure region (must match the workload RG)."
  default     = "eastus"
}

variable "admin_username" {
  type        = string
  description = "Windows VM admin username."
  default     = "markadmin"
}

variable "admin_password" {
  type        = string
  description = "Windows VM admin password. Set via TF_VAR_admin_password env var or GitHub secret. Never commit."
  sensitive   = true
}

variable "allowed_rdp_source_ip" {
  type        = string
  description = "CIDR allowed to RDP into the VM. Set to your public IP /32. Avoid '*' (open internet)."
  default     = "136.158.43.175/32"
}

variable "vm_size" {
  type        = string
  description = "VM SKU. B2s is the cheapest with usable RAM for a practice Windows VM."
  default     = "Standard_B2s"
}
