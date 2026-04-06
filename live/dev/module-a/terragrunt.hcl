include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "../../../modules//module-a"
}

inputs = {
  prefix = "remote-states-demo"
}
