terraform {
  required_version = ">= 1.0"
}

locals {
  composite = "${var.environment}:${var.from_module_a}"
}
