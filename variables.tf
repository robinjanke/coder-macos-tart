# Mac Host Configuration
variable "mac_host" {
  description = "Hostname or IP address of the Mac host running Tart. Set in Coder as tf_var_mac_host"
  type        = string
  sensitive   = false
}

variable "mac_user" {
  description = "Username for SSH connection to the Mac host. Set in Coder as tf_var_mac_user"
  type        = string
  sensitive   = false
}

variable "mac_password" {
  description = "Password for SSH connection to the Mac host. Set in Coder as tf_var_mac_password"
  type        = string
  sensitive   = true
}

variable "ssh_private_key_path" {
  description = "Path to SSH private key for connecting to Mac host. Set in Coder as tf_var_ssh_private_key_path"
  type        = string
  default     = "/home/coder/.ssh/id_ed25519"
  sensitive   = false
}

# GitLab Configuration
variable "gitlab_token" {
  description = "GitLab API token used to access GitLab API and clone repositories. Set in Coder as tf_var_gitlab_token"
  type        = string
  sensitive   = true
}

variable "gitlab_group_id" {
  description = "GitLab group ID to fetch subgroups from. Set in Coder as tf_var_gitlab_group_id"
  type        = string
  sensitive   = false
}

# Docker Registry Configuration
variable "registry_url" {
  description = "Docker registry URL for Tart VM images (e.g., registry.example.com). Set in Coder as tf_var_registry_url"
  type        = string
  sensitive   = false
}

variable "registry_user" {
  description = "Username for Docker registry authentication. Set in Coder as tf_var_registry_user"
  type        = string
  sensitive   = false
}

variable "registry_password" {
  description = "Password for Docker registry authentication. Set in Coder as tf_var_registry_password"
  type        = string
  sensitive   = true
}

variable "tart_image" {
  description = "Tart VM image name and tag (e.g., macos-sonoma:latest). Set in Coder as tf_var_tart_image"
  type        = string
  sensitive   = false
}
