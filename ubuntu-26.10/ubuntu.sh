#!/bin/bash
#
# This script configures a Ubuntu 26.10 (Stonking Stingray) distribution.

# Add cURL and upgrade
sudo apt update
sudo apt --yes --force-yes install curl

# Add Microsoft and Microsoft Azure repositories
curl -sL https://packages.microsoft.com/keys/microsoft.asc | sudo gpg --dearmor -o /etc/apt/trusted.gpg.d/microsoft.gpg
curl -sL https://packages.microsoft.com/keys/microsoft-2025.asc | sudo gpg --dearmor -o /etc/apt/trusted.gpg.d/microsoft-2025.gpg
echo "deb [arch=amd64] https://packages.microsoft.com/ubuntu/26.04/prod resolute main" | sudo tee /etc/apt/sources.list.d/microsoft-prod.list
echo "deb [arch=amd64] https://packages.microsoft.com/repos/azure-cli/ $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/azure-cli.list

# Add MongoDB
curl -fsSL https://www.mongodb.org/static/pgp/server-8.0.asc | sudo gpg --dearmor -o /usr/share/keyrings/mongodb-8.0.gpg
echo "deb [signed-by=/usr/share/keyrings/mongodb-8.0.gpg] https://repo.mongodb.org/apt/ubuntu noble/mongodb-org/8.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-8.0.list

# Update repository
sudo apt update

# Install common software
sudo apt --yes --force-yes install zsh subversion git meld colordiff xclip file-roller dos2unix remmina powershell azure-cli gh glab mssql-tools18 build-essential mongodb-mongosh flameshot
sudo apt upgrade

# Create directory for additional certificates
sudo mkdir /usr/local/share/ca-certificates/extra

# Install FNM
curl -fsSL https://fnm.vercel.app/install | bash

# Install Maven
cd ~/Downloads
wget https://dlcdn.apache.org/maven/maven-3/3.10.3/binaries/apache-maven-3.10.3-bin.tar.gz
tar -xvf apache-maven-3.10.3-bin.tar.gz
sudo mv apache-maven-3.10.3 /opt/apache-maven
