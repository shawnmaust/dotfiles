#!/bin/bash
# Finder: column view by default
defaults write com.apple.finder FXPreferredViewStyle -string clmv
killall Finder 2>/dev/null || true
