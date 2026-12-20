#!/usr/bin/env sh
set -eu

echo "Enabling ssh-agent service"
systemctl enable --user ssh-agent
