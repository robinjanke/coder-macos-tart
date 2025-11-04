data "coder_parameter" "ai_prompt" {
  form_type   = "textarea"
  name        = "AI Prompt"
  default     = ""
  icon        = "${data.coder_workspace.me.access_url}/icon/openai.svg"
  description = "Write a initial prompt for the AI to work on"
  mutable     = true
}

# GitLab Project Selection
data "gitlab_group_subgroups" "apps" {
  group_id = var.gitlab_group_id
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