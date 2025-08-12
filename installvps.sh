#!/bin/bash

echo " ██ ███    ███ ██    ██  ██████  ███████ ██    ██ ██   ██ ██  
██  ████  ████  ██  ██  ██    ██ ██      ██    ██ ██   ██  ██ 
██  ██ ████ ██   ████   ██    ██ █████   ██    ██ ███████  ██ 
██  ██  ██  ██    ██    ██    ██ ██       ██  ██  ██   ██  ██ 
 ██ ██      ██    ██     ██████  ██        ████   ██   ██ ██ "

echo Make your own Free VPS Hosting, Dont Allow Mining

read -p "Are you sure you want to proceed? Agree to not allow mining (y/n): " -n 1 -r
echo

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Installation aborted."
    exit 1
fi

cd ~

echo "Installing python3-pip and docker."
sudo apt update
sudo apt install -y python3-pip docker.io
echo Installed successfully

echo "Writing Dockerfile..."
cat <<EOF > Dockerfile
FROM ubuntu:22.04

RUN apt update
RUN apt install -y tmate
EOF

echo Made successfully - Building Docker image.
echo "Building Docker Image"
sudo docker build -t ubuntu-22.04-with-tmate .
echo Built successfully

echo "Downloading main.py from the GitHub repository..."
wget -O main.py https://raw.githubusercontent.com/katy-the-kat/discord-vps-creator/refs/heads/main/v3ds
echo Downloaded successfully

echo "Installing Python packages: discord and docker..."
pip3 install discord docker

echo "Updating main.py with fixed Discord token and server limit..."
sed -i "s|TOKEN = ''|TOKEN = 'LdgrTc6D1fhwq9FJRjMEYhanFr7xNCSaaR.GVesLG.Y5_fFUb2mQi78VzsqFS0qLIjrMiRwoYrcCMCFo'|" main.py
sed -i "s|SERVER_LIMIT = [0-9]\+|SERVER_LIMIT = 4|" main.py

echo "Starting the Discord bot..."
echo "To start the bot in the future, run: python3 main.py"
python3 main.py
