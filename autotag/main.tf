resource "dynatrace_autotag_v2" "sample" {
  name = "sample"
  rules_maintained_externally = true
}

resource "dynatrace_autotag_rules" "sample" {
  auto_tag_id = dynatrace_autotag_v2.sample.id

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
