#!/bin/bash
# Native installer rather than the brew cask: it auto-updates itself
command -v claude >/dev/null 2>&1 || curl -fsSL https://claude.ai/install.sh | bash
