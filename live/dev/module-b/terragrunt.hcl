include "root" {
  path = find_in_parent_folders()
}

dependency "module_a" {
  config_path = "../module-a"
}

terraform {
  source = "../../../modules//module-b"
}

inputs = {
  from_module_a = dependency.module_a.outputs.resource_label
  environment     = "dev"
}
