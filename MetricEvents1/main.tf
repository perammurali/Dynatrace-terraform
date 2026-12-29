terraform {
  required_providers {
    dynatrace = {
      source  = "dynatrace-oss/dynatrace"
      version = "1.109.0"
    }
  }
}

provider "dynatrace" {}

resource "dynatrace_metric_events" "alerts" {

  for_each = var.metric_events

  enabled = true
  summary = each.key

  event_template {
    title       = each.key
    description = each.value.description
    event_type  = each.value.event_type
    davis_merge = true
  }

  model_properties {
    type               = "STATIC_THRESHOLD"
    alert_condition    = each.value.alert_condition
    threshold          = each.value.threshold
    alert_on_no_data   = false
    samples            = each.value.samples
    violating_samples  = each.value.violating_samples
    dealerting_samples = each.value.dealerting_samples
  }

  query_definition {
    type        = "METRIC_KEY"
    metric_key  = each.value.metric_key
    aggregation = "AVG"
  }
}
