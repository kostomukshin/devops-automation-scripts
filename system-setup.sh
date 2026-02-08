#!/bin/bash
# system-setup.sh - Automated system setup script

echo "=== System Automated Setup ==="
echo "Setting up server: $(hostname)"
echo "Date: $(date)"

# Update packages
sudo apt update && sudo apt upgrade -y

# Install essential tools
sudo apt install -y htop curl wget tree unzip git

# Create project directories
mkdir -p /home/ssm-user/bootcamp-labs/{scripts,configs,logs,backups}

# Set proper permissions
chown -R ssm-user:ssm-user /home/ssm-user/bootcamp-labs

echo "Setup completed for server: $(hostname)"
