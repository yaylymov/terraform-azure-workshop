variable "subscription_id" {
  type        = string
  description = "Target Azure subscription ID."
}

variable "env" {
  type    = string
  default = "dev"
  validation {
    condition     = contains(["dev", "test", "prod"], var.env)
    error_message = "env must be one of dev, test, prod."
  }
}

variable "location" {
  type    = string
  default = "westeurope"
}

variable "subnets" {
  type = map(object({ cidr = string }))
  default = {
    app  = { cidr = "10.10.1.0/24" }
    data = { cidr = "10.10.2.0/24" }
    pe   = { cidr = "10.10.3.0/24" }
  }
}
