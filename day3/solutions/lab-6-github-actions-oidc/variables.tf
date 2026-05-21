variable "subscription_id" { type = string }

variable "github_owner" {
  type        = string
  description = "GitHub org or user that owns the repo, e.g. schwarz-it."
}

variable "github_repo" {
  type        = string
  description = "GitHub repository name, e.g. terraform-workshop."
}

variable "app_display_name" {
  type    = string
  default = "sp-terraform-workshop-ci"
}

variable "production_environment_name" {
  type    = string
  default = "production"
}
