#!/bin/bash

# It's recommended that 60Gb of space is needed for the installation of kali-linux-everything!

echo "Welcome to Quickstall. A quick script to install a dedicated flavor of Kali Linux"

echo "Please insert root password or switch to root and run script"

read -s rootpw

echo
echo "UPDATING & FULL UPGRADE"
echo

echo "$rootpw" | sudo -S apt update -y; sudo -S apt full-upgrade -y; sudo -S apt autoremove -y; sudo -S apt autoclean -y

echo
echo "Checking storage size..."
echo

storage_size=$(df -B1 --output=avail / | tail -n 1 | tr -d ' ')
required_bytes=60000000000

if (( storage_size < required_bytes )); then
    echo "Not enough storage!"
else

    metapackages=(default,
    large,
    everything,
    headless
    )

    echo "Availale Metapackages: " ${metapackages[@]}
    read -p "Choose Kali Metapackage: " choice
    echo
    
    if [ $choice == "everything" ]; then
        echo "$rootpw" | sudo -S apt install kali-linux-everything -y;
    elif [ $choice == "large" ]; then
        echo "$rootpw" | sudo -S apt install kali-linux-large -y;
    elif [ $choice == "default" ]; then
        echo "$rootpw" | sudo -S apt install kali-linux-default -y;
    elif [ $choice == "headless" ]; then
        echo "$rootpw" | sudo -S apt install kali-linux-headless -y;
    else
        echo "Exiting program"
    fi
fi

echo "Cleaning Up..."
cd ../ && rm -rf quickstall/