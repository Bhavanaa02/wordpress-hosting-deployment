#!/bin/bash

# ==================================================
# WordPress Hosting Deployment
# Initial Server Setup Script
# ==================================================

set -e

echo "=========================================="
echo " WordPress Hosting Deployment Setup"
echo "=========================================="

echo "[1/8] Updating system packages..."
sudo apt update && sudo apt upgrade -y

echo "[2/8] Installing essential utilities..."
sudo apt install -y \
wget \
curl \
git \
vim \
nano \
unzip \
zip \
htop \
net-tools \
software-properties-common \
apt-transport-https \
ca-certificates

echo "[3/8] Installing Apache Web Server..."
sudo apt install -y apache2 apache2-utils

echo "[4/8] Enabling Apache service..."
sudo systemctl enable apache2
sudo systemctl start apache2

echo "[5/8] Installing MariaDB..."
sudo apt install -y mariadb-server mariadb-client

echo "[6/8] Enabling MariaDB..."
sudo systemctl enable mariadb
sudo systemctl start mariadb

echo "[7/8] Installing UFW Firewall..."
sudo apt install -y ufw

echo "[8/8] Configuring basic firewall rules..."

sudo ufw default deny incoming
sudo ufw default allow outgoing

sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp

echo "Firewall configuration completed."

echo
echo "=========================================="
echo " Installed Versions"
echo "=========================================="

apache2 -v || true
mysql --version || true

echo
echo "=========================================="
echo " Service Status"
echo "=========================================="

sudo systemctl status apache2 --no-pager
sudo systemctl status mariadb --no-pager

echo
echo "=========================================="
echo " Initial Setup Complete"
echo "=========================================="

echo "Next Step:"
echo "Run wordpress-install.sh"