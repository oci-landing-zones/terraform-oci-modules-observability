# Copyright (c) 2026 Oracle and/or its affiliates.
# Licensed under the Universal Permissive License v 1.0 as shown at https://oss.oracle.com/licenses/upl.

# For internal use by the Logging module only.
terraform {
  required_providers {
    oci = {
      source = "oracle/oci"
    }
  }
}

variable "compartment_id" {
  type = string
}

data "oci_identity_compartment" "this" {
  id = var.compartment_id

  lifecycle {
    postcondition {
      condition     = self.id == var.compartment_id
      error_message = "VALIDATION FAILURE: compartment id \"${var.compartment_id}\" not found."
    }
  }
}

output "id" {
  value = data.oci_identity_compartment.this.id
}
