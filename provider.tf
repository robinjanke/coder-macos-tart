terraform {
  required_providers {
    coder = {
      source  = "coder/coder"
      version = ">=2.4.0"
    }
    null = {
      source  = "hashicorp/null"
      version = "3.2.3"
    }
    ssh = {
      source  = "loafoe/ssh"
      version = "2.7.0"
    }
    gitlab = {
      source  = "gitlabhq/gitlab"
      version = "18.3.0"
    }
    # terraform = {
    #   source  = "builtin/terraform"
    # }
  }
}

provider "gitlab" {
  token = data.coder_parameter.gitlab_token.value
}