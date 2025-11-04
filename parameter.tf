data "coder_parameter" "ai_prompt" {
  form_type   = "textarea"
  name        = "AI Prompt"
  default     = ""
  icon        = "${data.coder_workspace.me.access_url}/icon/openai.svg"
  description = "Write a initial prompt for the AI to work on"
  mutable     = true
}

# GitLab Configuration
data "coder_parameter" "gitlab_token" {
  name        = "GitLab Token"
  description = "Token used to access GitLab API and clone repositories"
  icon        = "${data.coder_workspace.me.access_url}/icon/gitlab.svg"
  type        = "string"
  mutable     = false
}

data "coder_parameter" "gitlab_group_id" {
  name        = "GitLab Group ID"
  description = "The GitLab group ID to fetch subgroups from"
  icon        = "${data.coder_workspace.me.access_url}/icon/gitlab.svg"
  type        = "string"
  mutable     = false
}

data "gitlab_group_subgroups" "apps" {
  group_id = data.coder_parameter.gitlab_group_id.value
}

data "coder_parameter" "gitlab_project" {
  name        = "GitLab Project"
  description = "Select a GitLab project you want to work on"
  icon        = "${data.coder_workspace.me.access_url}/icon/gitlab.svg"

  // form_type   = "dropdown"
  type = "string"

  mutable = true

  # For each data.gitlab_group_subgroups.apps.subgroups add a option block
  dynamic "option" {
    for_each = data.gitlab_group_subgroups.apps.subgroups
    content {
      name  = option.value.name
      value = option.value.full_path
      #icon  = ((option.value.avatar_url == "") ? "${data.coder_workspace.me.access_url}/icon/gitlab.svg" : option.value.avatar_url)
      icon = "${data.coder_workspace.me.access_url}/icon/gitlab.svg"
    }
  }
}

# Mac Host Configuration
data "coder_parameter" "mac_host" {
  name        = "Mac Host"
  description = "Hostname or IP address of the Mac host"
  icon        = "${data.coder_workspace.me.access_url}/icon/apple-black.svg"
  type        = "string"
  default     = "my-native-macos-host.local"
  mutable     = false
}

data "coder_parameter" "mac_user" {
  name        = "Mac User"
  description = "Username for SSH connection to the Mac host"
  icon        = "${data.coder_workspace.me.access_url}/icon/apple-black.svg"
  type        = "string"
  default     = "my-local-mac-users"
  mutable     = false
}

data "coder_parameter" "mac_password" {
  name        = "Mac Password"
  description = "Password for SSH connection to the Mac host"
  icon        = "${data.coder_workspace.me.access_url}/icon/apple-black.svg"
  type        = "string"
  mutable     = false
}

data "coder_parameter" "ssh_private_key_path" {
  name        = "SSH Private Key Path"
  description = "Path to SSH private key for connecting to Mac host"
  icon        = "${data.coder_workspace.me.access_url}/icon/terminal.svg"
  type        = "string"
  default     = "/home/coder/.ssh/id_ed25519"
  mutable     = false
}

# Docker Registry Configuration
data "coder_parameter" "registry_url" {
  name        = "Registry URL"
  description = "Docker registry URL for Tart VM images"
  icon        = "${data.coder_workspace.me.access_url}/icon/docker.svg"
  type        = "string"
  mutable     = false
}

data "coder_parameter" "registry_user" {
  name        = "Registry User"
  description = "Docker registry username"
  icon        = "${data.coder_workspace.me.access_url}/icon/docker.svg"
  type        = "string"
  mutable     = false
}

data "coder_parameter" "registry_password" {
  name        = "Registry Password"
  description = "Docker registry password"
  icon        = "${data.coder_workspace.me.access_url}/icon/docker.svg"
  type        = "string"
  mutable     = false
}

data "coder_parameter" "tart_image" {
  name        = "Tart Image"
  description = "Tart VM image name and tag"
  icon        = "${data.coder_workspace.me.access_url}/icon/apple-black.svg"
  type        = "string"
  mutable     = false
}