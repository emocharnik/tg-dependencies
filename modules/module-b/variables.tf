variable "from_module_a" {
  type        = string
  description = "Output from module-a (e.g. resource_label)."
}

variable "environment" {
  type        = string
  description = "Local input for module-b only."
  default     = "dev"
}
