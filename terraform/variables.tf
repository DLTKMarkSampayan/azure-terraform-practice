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
