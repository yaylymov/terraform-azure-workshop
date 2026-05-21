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

variable "subnets" {
  type = map(object({ cidr = string }))
  default = {
    app  = { cidr = "10.40.1.0/24" }
    data = { cidr = "10.40.2.0/24" }
    pe   = { cidr = "10.40.3.0/24" }
  }
}
