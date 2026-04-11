variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "location" {
  description = "Azure location"
  type        = string
  default     = "eastus"
}

variable "prefix" {
  description = "Prefix used to name Azure resources"
  type        = string
  default     = "jay-cae"
}

variable "app_env" {
  description = "Application environment name"
  type        = string
  default     = "dev"
}
