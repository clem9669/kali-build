#!/bin/bash
set -euo pipefail
IFS=$'\n\t'
# http://redsymbol.net/articles/unofficial-bash-strict-mode/

echo "[*] Installing linux basics"
sudo apt-get update && sudo apt-get upgrade -y

# Pre-seed the interactive prompts for iptables-persistent
echo "iptables-persistent iptables-persistent/autosave_v4 boolean true" | sudo debconf-set-selections
echo "iptables-persistent iptables-persistent/autosave_v6 boolean true" | sudo debconf-set-selections

# Install base packages including iptables and iptables-persistent
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y \
    pipx curl git wget whiptail fastfetch ufw feh ca-certificates \
    iptables iptables-persistent

echo "[*] Installing Pipx & Ansible"
pipx install ansible --force --include-deps
pipx ensurepath
export PATH="$PATH:$HOME/.local/bin"

echo "[*] Installing Ansible Galaxy Collections"
$HOME/.local/bin/ansible-galaxy install -r requirements.yml
echo "[*] All good, now run:"
echo "bash install.sh"