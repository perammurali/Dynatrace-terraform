terraform {
  required_providers {
    dynatrace = {
      source  = "dynatrace-oss/dynatrace"
      version = "~> 1.110.0"
    }
  }
}

provider "dynatrace" {}

variable "tag_name" {
  type    = string
  default = "tf-lab-auto-tag"
}

resource "dynatrace_autotag_v2" "sample" {
  name = var.tag_name

  rules {
    rule {
      type                = "SELECTOR"
      enabled             = true
      entity_selector     = "type(SERVICE)"
      value_format        = "disabled"
      value_normalization = "Leave text as-is"
    }
  }
}

output "auto_tag_id" {
  value = dynatrace_autotag_v2.sample.id
}
