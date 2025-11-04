#!/bin/bash
# This script sets up a macOS VM using Tart on a Linux host.

# Make sure the script exits on any error
set -Eeuo pipefail

# Make sure that CODER_WORKSPACE_NAME is set
export CODER_WORKSPACE_NAME="${coder_workspace_name}"

# Registry configuration from Terraform template
export REGISTRY_URL="${registry_url}"
export REGISTRY_USER="${registry_user}"
export REGISTRY_PASSWORD="${registry_password}"
export IMAGE="${image}"

# Validate required environment variables
if [[ -z "$REGISTRY_URL" || -z "$REGISTRY_USER" || -z "$REGISTRY_PASSWORD" || -z "$IMAGE" ]]; then
  echo "❌ Error: Required environment variables not set (REGISTRY_URL, REGISTRY_USER, REGISTRY_PASSWORD, IMAGE)"
  exit 1
fi

# Setup the VM
echo "🤖 Going to login to the registry and pull the image..."
echo "$REGISTRY_PASSWORD" | /opt/homebrew/bin/docker login --username "$REGISTRY_USER" --password-stdin "$REGISTRY_URL"
/opt/homebrew/bin/tart pull "$REGISTRY_URL/$IMAGE"
echo "✅ Pulled image $REGISTRY_URL/$IMAGE successfully."

echo "🤖 Going to clone the VM..."
/opt/homebrew/bin/tart clone "$REGISTRY_URL/$IMAGE" "coder-$CODER_WORKSPACE_NAME"
echo "✅ VM cloned successfully to coder-$CODER_WORKSPACE_NAME."

# Start the VM
echo "🤖 Going to start the VM..."
nohup /opt/homebrew/bin/tart run "coder-$CODER_WORKSPACE_NAME" 1>/dev/null 2>/dev/null &
echo "✅ VM coder-$CODER_WORKSPACE_NAME started successfully."

# Wait for the VM to boot up
echo "🤖 Checking if the VM is started every 3 seconds, timeout after 120 seconds..."
# Check every 3 seconds if the vm is started by checking if started is in the output of `tart get`
current_wait=0
while ! /opt/homebrew/bin/tart get "coder-$CODER_WORKSPACE_NAME" | grep -q "running"; do
  echo "⚠️ VM is not started yet, waiting for 3 seconds..."
  sleep 3
  current_wait=$((current_wait + 3))
  if [ $current_wait -ge 120 ]; then
    echo "❌ Timeout waiting for VM to start after 120 seconds exiting..."
    exit 1
  fi
done

# Setup repositories inside the VM
echo "🤖 Going to setup the repositories inside the VM..."
/opt/homebrew/bin/tart exec "coder-$CODER_WORKSPACE_NAME" /usr/local/bin/setup-repositories --gitlab_group_path="${gitlab_group_path}" --private-ssh-key-base64="${private_ssh_key_base64}" --full-name="${full_name}" --username="${username}" --gitlab-token="${gitlab_token}"
echo "✅ Repositories setup successfully."

## Setup the MacOS System
#echo "🤖 Going to setup the macOS system inside the VM..."
#/opt/homebrew/bin/tart exec "coder-$CODER_WORKSPACE_NAME" /usr/local/bin/setup-macos
#echo "✅ macOS system setup successfully."

# Start coder services inside the VM
echo "🤖 Going to start the coder services inside the VM..."
/opt/homebrew/bin/tart exec "coder-$CODER_WORKSPACE_NAME" /usr/local/bin/start-coder-services --coder_workspace_name="${coder_workspace_name}" --coder_agent_url="${coder_agent_url}" --coder_agent_token="${coder_agent_token}"
echo "✅ Coder services started successfully."

echo "🎉 macOS VM setup completed successfully."