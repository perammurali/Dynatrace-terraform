terraform {
  required_providers {
    dynatrace = {
      source  = "dynatrace-oss/dynatrace"
      version = "1.109.0"
    }
  }
}

provider "dynatrace" {}

resource "dynatrace_metric_events" "disk_usage_alert" {
  enabled = true
  summary = "High Disk Usage Alert"

  event_template {
    title       = "High Disk Usage"
    description = "Disk usage exceeded the configured threshold."
    event_type  = "CUSTOM_ALERT"
    davis_merge = true
  }

  model_properties {
    type               = "STATIC_THRESHOLD"
    alert_condition    = "ABOVE"
    threshold          = 90
    alert_on_no_data   = false
    samples            = 5
    violating_samples  = 3
    dealerting_samples = 5
  }

  query_definition {
    type        = "METRIC_KEY"
    metric_key  = "builtin:host.disk.usedPct"
    aggregation = "AVG"
  }
}
