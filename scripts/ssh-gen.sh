#!/bin/bash

read -p "Enter name for key: " name

KEY="$HOME/.ssh/$name"

if [ -n "$name" ]; then
    if [ ! -d "$HOME/.ssh" ]; then
        mkdir -m 700 "$HOME/.ssh"
    fi

    if [ ! -f "$KEY" ]; then
        ssh-keygen -t ed25519 -f "$KEY"
    else
        echo "Error: $name already exists, pick a different name"
        exit 1
    fi
else
    echo "Error: no name entered, enter a valid file name"
    exit 1
fi
