#!/usr/bin/env bash
# setup-server.sh - baseline setup for a fresh Ubuntu/Debian test server.
# Review before running with sudo. Learning project: no secrets, no deploy.
set -euo pipefail
echo "Updating package lists..."
sudo apt-get update -y
echo "Installing common tools..."
sudo apt-get install -y curl wget git vim htop unzip net-tools
sudo apt-get install -y unattended-upgrades || true
echo "Baseline setup complete."
git --version
curl --version | head -1
