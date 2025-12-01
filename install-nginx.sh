#!/bin/bash

# --- Idempotency Check ---
# Check if the marker file exists. If it does, the script has already run successfully.
if [ -f /var/local/nginx_installed ]; then
    echo "Nginx is already installed and configured. Exiting (Idempotent)."
    exit 0
fi

# --- Installation and Configuration ---
echo "Starting Nginx installation and UFW configuration..."

# Update package lists and install Nginx
sudo apt-get update
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y nginx

# Configure UFW rules for Nginx (HTTP/HTTPS) and SSH
# Using explicit ports (80, 443, 22) is more reliable than profile names.
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw allow 22/tcp

# Enable UFW non-interactively
echo "Enabling UFW..."
echo y | sudo ufw enable

# --- Idempotency Mark ---
# Create a marker file to signal successful completion
sudo mkdir -p /var/local
sudo touch /var/local/nginx_installed

echo "Nginx installation script complete."
