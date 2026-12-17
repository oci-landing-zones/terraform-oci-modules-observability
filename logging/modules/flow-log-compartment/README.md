# Flow log compartment lookup

**Internal use only.** Configure bulk flow logs through `logging_configuration.flow_logs` in the [Logging module](../../README.md#defining-flow-logs). Direct use of this child module is unsupported.

## Why this module exists

When a single `oci_identity_compartment` data block uses `for_each`, Terraform 1.5.7 can evaluate a postcondition on `self.id` before it has recorded changes for the other instances. This [Terraform bug](https://github.com/hashicorp/terraform/pull/35895) can stop a parallel plan with `Missing pending object in plan`.

Logging uses `for_each` on the module call so each instance validates a single compartment. The postcondition rejects a missing OCID or one that differs from the requested OCID. An empty inventory alone cannot distinguish a failed lookup from a valid compartment with no matching targets.
