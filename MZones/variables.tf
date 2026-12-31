variable "app_host_groups" {
  description = "Mapping of Management Zones to Host Groups"

  type = map(string)

  default = {
    app1 = "app1"
    app2 = "app2"
    app3 = "app3"
    app4 = "app4"
    app5 = "app5"
  }
}
