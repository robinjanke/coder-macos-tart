resource "coder_agent" "dev" {
  arch = "amd64"
  auth = "token"
  os   = "darwin"
  dir  = "/Users/admin/project/${data.coder_parameter.gitlab_project.value}"

  resources_monitoring {
    memory {
      enabled   = true
      threshold = 80
    }
    volume {
      enabled   = true
      path      = "/Users"
      threshold = 80
    }
  }
  metadata {
    display_name = "CPU Usage"
    key          = "cpu_usage"
    script       = "coder stat cpu"
    interval     = 10
    timeout      = 1
    order        = 2
  }
  metadata {
    display_name = "RAM Usage"
    key          = "ram_usage"
    script       = "coder stat mem"
    interval     = 10
    timeout      = 1
    order        = 1
  }
  api_key_scope = "all"
}
