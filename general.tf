resource "coder_metadata" "workspace_info" {
  resource_id = data.coder_workspace.me.id
  icon        = "${data.coder_workspace.me.access_url}/icon/apple-black.svg"
  # icon = "https://www.doppelt-digital.de/favicon.svg"
  item {
    key   = "VM Name"
    value = "coder-${data.coder_workspace.me.name}"
  }
  item {
    key   = "VM Host"
    value = data.coder_parameter.mac_host.value
  }
}

data "coder_workspace" "me" {

}

data "coder_workspace_owner" "me" {

}

resource "ssh_resource" "setup_tart_vm_script" {
  count    = data.coder_workspace.me.start_count == 0 ? 0 : 1
  host     = data.coder_parameter.mac_host.value
  user     = data.coder_parameter.mac_user.value
  agent    = false
  password = data.coder_parameter.mac_password.value

  file {
    content = templatefile("${path.module}/setup-tart-vm.sh", {
      coder_workspace_name   = data.coder_workspace.me.name
      coder_agent_url        = data.coder_workspace.me.access_url
      coder_agent_token      = coder_agent.dev.token
      gitlab_group_path      = data.coder_parameter.gitlab_project.value
      private_ssh_key_base64 = base64encode(data.coder_workspace_owner.me.ssh_private_key)
      full_name              = data.coder_workspace_owner.me.full_name
      username               = data.coder_workspace_owner.me.name
      gitlab_token           = data.coder_parameter.gitlab_token.value
      registry_url           = data.coder_parameter.registry_url.value
      registry_user          = data.coder_parameter.registry_user.value
      registry_password      = data.coder_parameter.registry_password.value
      image                  = data.coder_parameter.tart_image.value
    })
    destination = "/Users/${data.coder_parameter.mac_user.value}/tart/setup-tart-vm-${data.coder_workspace.me.name}.sh"
    permissions = "0700"
  }

  retry_delay = "3s"
  timeout     = "30s"
}

resource "terraform_data" "destroy_tart_vm" {
  count = data.coder_workspace.me.start_count == 0 ? 0 : 1

  input = {
    vm_name = "coder-${data.coder_workspace.me.name}"
    user = data.coder_parameter.mac_user.value
    host = data.coder_parameter.mac_host.value
  }

  connection {
    type = "ssh"
    user = self.input.user
    host = self.input.host
    private_key = file(data.coder_parameter.ssh_private_key_path.value)
  }

  provisioner "remote-exec" {
    when = destroy
    inline = [
      # stop Coder agent
      "/opt/homebrew/bin/tart suspend ${self.input.vm_name}",
    ]
  }
}

resource "null_resource" "setup_tart_vm" {
  count = data.coder_workspace.me.start_count == 0 ? 0 : 1
  depends_on = [
    ssh_resource.setup_tart_vm_script
  ]
  connection {
    type = "ssh"
    user = data.coder_parameter.mac_user.value
    host = data.coder_parameter.mac_host.value
    private_key = file(data.coder_parameter.ssh_private_key_path.value)
  }

  provisioner "remote-exec" {
    inline = [
      # start Coder agent
      "/Users/${data.coder_parameter.mac_user.value}/tart/setup-tart-vm-${data.coder_workspace.me.name}.sh",
    ]
  }
}

# resource "coder_script" "setup_macos" {
#   agent_id     = coder_agent.dev.id
#   display_name = "Setup MacOS"
#   script       = "/usr/local/bin/setup-macos"
#   icon = "${data.coder_workspace.me.access_url}/icon/apple-black.svg"
#   run_on_start = true
#   run_on_stop = false
# }