terraform {
  required_version = ">= 1.0"
}

# Example: derive a name from an input (no cloud resources required).
locals {
  resource_label = "${var.prefix}-shared"
}
