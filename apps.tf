resource "coder_app" "vim" {
  agent_id     = coder_agent.dev.id
  slug         = "vim"
  display_name = "Vim"
  icon         = "${data.coder_workspace.me.access_url}/icon/terminal.svg"
  command      = "vim"
  open_in      = "tab"
}

module "code-server" {
  count     = data.coder_workspace.me.start_count
  source    = "registry.coder.com/coder/code-server/coder"
  version   = "1.3.1"
  agent_id  = coder_agent.dev.id
  subdomain = false
  install_prefix = "/usr/local"
  auto_install_extensions = true
  open_in = "tab"
  folder    = "/Users/admin/project/${data.coder_parameter.gitlab_project.value}"
}

resource "coder_app" "novnc" {
  agent_id     = coder_agent.dev.id
  slug         = "novnc"
  display_name = "NoVNC"
  icon         = "${data.coder_workspace.me.access_url}/icon/novnc.svg"
  url          = "http://127.0.0.1:8080"
  subdomain = false
  healthcheck {
    interval  = 5
    threshold = 10
    url       = "http://127.0.0.1:8080"
  }
}