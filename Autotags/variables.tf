variable "app_host_groups" {
  description = "Mapping of auto tags to host groups"

  type = map(string)

  default = {
    app1 = "app1"
    app2 = "app2"
    app3 = "app3"
    app4 = "app4"
    app5 = "app5"
  }
}
