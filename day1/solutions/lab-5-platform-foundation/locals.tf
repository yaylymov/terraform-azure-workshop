locals {
  base_name = "schwarz-tf-${var.env}-weu"
  tags = {
    environment = var.env
    owner       = "platform-team"
    workload    = "terraform-workshop"
    managed_by  = "terraform"
  }
}
