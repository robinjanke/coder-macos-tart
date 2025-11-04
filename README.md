# 🤖 doppelt.digital MacOS

__Redefining Software Development__

This Coder Template will setup a MacOS environment for developing apps and websites, developed by doppelt.digital

## Features

This template will create a new MacOS based VM together with a Coder Workspace that includes:

- MacOS environment running on Apple Silicon
- Code-Server (VSCode in the browser)
- OpenAI Codex running with a ready-made connection to self-hosted LLMs
- Pre-installed development tools for web and app development, installed via asdf

## Configuration

This template requires several Terraform variables to be configured in Coder. These variables must be set as **environment variables** in your Coder template settings with the `tf_var_` prefix.

### Required Variables

Navigate to your Coder deployment settings and add the following environment variables:

#### Mac Host Configuration
- `tf_var_mac_host` - Hostname or IP address of the Mac host running Tart
- `tf_var_mac_user` - Username for SSH connection to the Mac host
- `tf_var_mac_password` - Password for SSH connection to the Mac host (sensitive)
- `tf_var_ssh_private_key_path` - Path to SSH private key (default: `/home/coder/.ssh/id_ed25519`)

#### GitLab Configuration
- `tf_var_gitlab_token` - GitLab API token for accessing repositories (sensitive)
- `tf_var_gitlab_group_id` - GitLab group ID to fetch subgroups from

#### Docker Registry Configuration
- `tf_var_registry_url` - Docker registry URL for Tart VM images (e.g., `registry.example.com`)
- `tf_var_registry_user` - Username for Docker registry authentication
- `tf_var_registry_password` - Password for Docker registry authentication (sensitive)
- `tf_var_tart_image` - Tart VM image name and tag (e.g., `macos-sonoma:latest`)

### How to Set Variables in Coder

1. Navigate to your Coder deployment
2. Go to **Templates** > Select this template > **Settings** > **Variables**
3. Add each variable with the `tf_var_` prefix
4. Mark sensitive variables (passwords, tokens) as **sensitive**
5. Save your changes

**Example:**
```
Name: tf_var_mac_host
Value: my-mac-host.local
Sensitive: No

Name: tf_var_gitlab_token
Value: glpat-xxxxxxxxxxxx
Sensitive: Yes
```

## Usage

1. Create a new Coder Workspace
2. Select the "doppelt.digital MacOS" template
3. Select the project you want to work in
4. Have fun coding

## How does it work?

Under the hood, this template creates a new MacOS VM on a Physical Mac using Tart. The VM Image used for that is already
pre-installed with all the necessary tools and configurations to run a MacOS environment. We build this image using
Packer and custom ansible scripts.

**Step 1:** Terraform will apply all the resources and run the setup-tart-vm.sh script
**Step 2:** The setup-tart-vm.sh script will create a new MacOS VM using Tart and the pre-built image
**Step 3:** The VM will be started together with all services