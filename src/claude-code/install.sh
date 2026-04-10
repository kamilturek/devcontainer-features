#!/bin/bash
set -e

echo "Installing Claude Code CLI..."

# The official installer places the binary in $HOME/.claude, so we must run it
# as the dev container user, not as root.
su - "${_REMOTE_USER}" -c 'curl -fsSL https://claude.ai/install.sh | bash'

echo "Done. Run 'claude --version' to verify the installation."
