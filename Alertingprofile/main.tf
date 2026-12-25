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
  name = "tf-lab-${var.team_name}"
}

output "alerting_profile_id" {
  value = dynatrace_alerting.team_a.id
}
