variable "mac_user" {
  sensitive = false
  default   = "my-local-mac-users"
}

variable "mac_host" {
  sensitive = false
  default   = "my-native-macos-host.local"
}

variable "gitlab_token" {
  description = "Token used by the glab cli to clone all the repositories from the selected GitLab Group."
  sensitive = true
  default   = "xxx"
}