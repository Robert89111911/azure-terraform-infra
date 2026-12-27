locals {
  rg_name = "rg-${var.project}"

  common_tags = {
    project     = var.project
    environment = var.environment
    managed_by  = "terraform"
    owner       = "robert"
  }
}