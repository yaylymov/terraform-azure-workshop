variable "subscription_id" {
  type = string
}

variable "rg_name" {
  type    = string
  default = "rg-import-demo"
}

variable "acr_name" {
  type = string
}

variable "location" {
  type    = string
  default = "westeurope"
}
