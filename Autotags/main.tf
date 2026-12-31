terraform {
  required_providers {
    dynatrace = {
      source  = "dynatrace-oss/dynatrace"
      version = "1.109.0"
    }
  }
}

provider "dynatrace" {}

resource "dynatrace_autotag_v2" "app_tags" {
  for_each = var.app_host_groups

  name        = each.key
  description = "Auto tag based on Host Group ${each.value}"

  rules {

    # Rule 1: Host Group Name
    # Host -> Process Group

    rule {
      type                = "ME"
      enabled             = true
      value_normalization = "Leave text as-is"

      attribute_rule {
        entity_type = "HOST"

        host_to_pgpropagation = true

        conditions {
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
    # Process Group -> Host and Service

    rule {
      type                = "ME"
      enabled             = true
      value_normalization = "Leave text as-is"

      attribute_rule {
        entity_type = "PROCESS_GROUP"

        pg_to_host_propagation    = true
        pg_to_service_propagation = true

        conditions {
          condition {
            key            = "HOST_GROUP_NAME"
            operator       = "EQUALS"
            string_value   = each.value
            case_sensitive = false
          }
        }
      }
    }

    # Rule 3: Service
    # Service -> Host and Process Group

    rule {
      type                = "ME"
      enabled             = true
      value_normalization = "Leave text as-is"

      attribute_rule {
        entity_type = "SERVICE"

        service_to_host_propagation = true
        service_to_pgpropagation    = true

        conditions {
          condition {
            key            = "HOST_GROUP_NAME"
            operator       = "EQUALS"
            string_value   = each.value
            case_sensitive = false
          }
        }
      }
    }
  }
}
