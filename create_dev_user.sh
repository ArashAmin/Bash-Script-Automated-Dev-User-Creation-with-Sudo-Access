#!/bin/bash

USERNAME="devuser"
PASSWORD="Dev123!"

if id "$USERNAME" &>/dev/null; then
    echo "user $USERNAME exists!"
    exit 1
fi

echo "initial $USERNAME..."
echo "$USERNAME:$PASSWORD" | sudo chpasswd
sudo adduser --gecos "" --disabled-password $USERNAME
echo "$USERNAME:$PASSWORD" | sudo chpasswd

sudo usermod -aG sudo $USERNAME

echo "user $USERNAME create and give sudo."
