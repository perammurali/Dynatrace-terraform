terraform {
  required_providers {
    dynatrace = {
      source  = "dynatrace-oss/dynatrace"
      version = "1.109.0"
    }
  }
}

provider "dynatrace" {}

resource "dynatrace_management_zone_v2" "app_mz" {
  for_each = var.app_host_groups

  name        = each.key
  description = "Management Zone for Host Group ${each.value}"

  rules {

    # Rule 1: Host Group Name
    rule {
      type    = "ME"
      enabled = true

      attribute_rule {
        entity_type = "HOST"

        host_to_pgpropagation = true

        attribute_conditions {
          condition {
            key            = "HOST_GROUP_NAME"
            operator       = "EQUALS"
            string_value   = each.value
            case_sensitive = false
          }
        }
      }
    }

    # Rule 2: Process Group
    rule {
      type    = "ME"
      enabled = true

      attribute_rule {
        entity_type = "PROCESS_GROUP"

        pg_to_host_propagation    = true
        pg_to_service_propagation = true

        attribute_conditions {
          condition {
