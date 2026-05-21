locals {
  base_name = "${var.workload}-${var.env}-${var.location_short}"

  tags = {
    env        = var.env
    workload   = var.workload
    owner      = var.owner
    managed_by = "terraform"
    workshop   = "schwarz-it-tf"
  }
}
