terraform {
  required_providers {
    dynatrace = {
      source  = "dynatrace-oss/dynatrace"
      version = "~> 1.0"
    }
  }
}

provider "dynatrace" {}

variable "team_name" {
  type    = string
  default = "team-a"
}

resource "dynatrace_alerting" "team_a" {
  name            = "tf-lab-${var.team_name}"
  management_zone = ""
  rules {
    rule {
      include_mode     = "INCLUDE_ALL"
      tags             = ["EnvironmentA:production", "Team:test"]
      delay_in_minutes = 0
      severity_level   = "AVAILABILITY"
    }
    rule {
      include_mode     = "INCLUDE_ALL"
      tags             = ["EnvironmentB:production", "Team:test"]
      delay_in_minutes = 0
      severity_level   = "CUSTOM_ALERT"
    }
    rule {
      include_mode     = "INCLUDE_ALL"
      tags             = ["EnvironmentC:production", "Team:test"]
      delay_in_minutes = 0
      severity_level   = "ERRORS"
    }
    rule {
      include_mode     = "INCLUDE_ALL"
      tags             = ["EnvironmentD:production", "Team:test"]
      delay_in_minutes = 0
      severity_level   = "MONITORING_UNAVAILABLE"
    }
    rule {
      include_mode     = "INCLUDE_ALL"
      tags             = ["EnvironmentE:production", "Team:test"]
      delay_in_minutes = 0
      severity_level   = "PERFORMANCE"
    }
    rule {
      include_mode     = "INCLUDE_ALL"
      tags             = ["EnvironmentF:production", "Team:test"]
      delay_in_minutes = 0
      severity_level   = "RESOURCE_CONTENTION"
    }
  }
}

output "alerting_profile_id" {
  value = dynatrace_alerting.team_a.id
}
