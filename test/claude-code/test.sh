#!/bin/bash
set -e

# shellcheck source=/dev/null
source dev-container-features-test-lib

check "claude-code installed" bash -c "claude --version"

reportResults
