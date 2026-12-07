#!/bin/bash

KEYS="$(ls -I config -I *.pub -I known* $HOME/.ssh)"

PS3="Choose a key: " 

select key in $KEYS 
do
    read -p "Enter system FQDN: " fqdn
    ssh-copy-id -i "$HOME/.ssh/$key.pub" "$fqdn"

    if [ $? -eq 0 ]; then
        echo "Info: $key successfully copied to $fqdn"
        exit 0
    else
        echo "Error: $key not copied to $fqdn"
        exit 1
    fi
done
