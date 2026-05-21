variable "env" {
  description = "Environment shortcode (dev|test|prod)."
  type        = string
  default     = "dev"
  validation {
    condition     = contains(["dev", "test", "prod"], var.env)
    error_message = "env must be dev, test or prod."
  }
}

variable "location" {
  description = "Azure region."
  type        = string
  default     = "westeurope"
}

variable "location_short" {
  description = "Short code for the region used in names."
  type        = string
  default     = "weu"
}

variable "owner" {
  description = "Owner tag — typically your username."
  type        = string
}

variable "workload" {
  description = "Workload / project shortcode."
  type        = string
  default     = "tfws"
}

variable "origin_hostname" {
  description = "Hostname of your Function App from Lab 1 (e.g. func-foo.azurewebsites.net)."
  type        = string
}
