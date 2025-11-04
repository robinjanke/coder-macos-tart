variable "mac_user" {
  description = "Username for SSH connection to the Mac host"
  sensitive   = false
  default     = "my-local-mac-users"
}

variable "mac_host" {
  description = "Hostname or IP address of the Mac host"
  sensitive   = false
  default     = "my-native-macos-host.local"
}

variable "mac_password" {
  description = "Password for SSH connection to the Mac host"
  sensitive   = true
}

variable "ssh_private_key_path" {
  description = "Path to SSH private key for connecting to Mac host"
  sensitive   = false
  default     = "/home/coder/.ssh/id_ed25519"
}

variable "gitlab_token" {
  description = "Token used by the glab cli to clone all the repositories from the selected GitLab Group."
  sensitive   = true
}

variable "gitlab_group_id" {
  description = "GitLab group ID to fetch subgroups from"
  sensitive   = false
}

variable "registry_url" {
  description = "Docker registry URL for Tart VM images"
  sensitive   = false
}

variable "registry_user" {
  description = "Docker registry username"
  sensitive   = false
}

variable "registry_password" {
  description = "Docker registry password"
  sensitive   = true
}

variable "tart_image" {
  description = "Tart VM image name and tag"
  sensitive   = false
}

variable "region" {
  description = "AWS region (if AWS provider is used)"
  sensitive   = false
  default     = "us-east-1"
}