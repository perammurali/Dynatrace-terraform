variable "metric_events" {
  type = map(object({
    metric_key         = string
    threshold          = number
    alert_condition    = string
    event_type         = string
    description        = string
    samples            = number
    violating_samples  = number
    dealerting_samples = number
  }))

  default = {
    disk_usage = {
      metric_key         = "builtin:host.disk.usedPct"
      threshold          = 90
      alert_condition    = "ABOVE"
      event_type         = "CUSTOM_ALERT"
      description        = "Disk usage exceeded 90%"
      samples            = 3
      violating_samples  = 3
      dealerting_samples = 3
    }

    cpu_usage = {
      metric_key         = "builtin:host.cpu.usage"
      threshold          = 85
      alert_condition    = "ABOVE"
      event_type         = "CUSTOM_ALERT"
      description        = "CPU usage exceeded 85%"
      samples            = 5
      violating_samples  = 3
      dealerting_samples = 5
    }

    memory_usage = {
      metric_key         = "builtin:host.mem.usage"
      threshold          = 90
      alert_condition    = "ABOVE"
      event_type         = "CUSTOM_ALERT"
      description        = "Memory usage exceeded 90%"
      samples            = 5
      violating_samples  = 3
      dealerting_samples = 5
    }

    disk_available = {
      metric_key         = "builtin:host.disk.avail"
      threshold          = 10
      alert_condition    = "BELOW"
      event_type         = "CUSTOM_ALERT"
      description        = "Available disk space dropped below 10"
      samples            = 5
      violating_samples  = 3
      dealerting_samples = 5
    }

    network_errors = {
      metric_key         = "builtin:host.net.nic.errors"
      threshold          = 100
      alert_condition    = "ABOVE"
      event_type         = "CUSTOM_ALERT"
      description        = "Network errors exceeded 100"
      samples            = 5
      violating_samples  = 3
      dealerting_samples = 5
    }
  }
}
