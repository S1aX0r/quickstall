#!/bin/bash

# It's recommended that 60Gb of space is needed for the installation of kali-linux-everything!

cat << 'EOF'
   ____        _      __        __        ____
  / __ \__  __(_)____/ /_______/ /_____ _/ / /
 / / / / / / / / ___/ //_/ ___/ __/ __ `/ / / 
/ /_/ / /_/ / / /__/ ,< (__  ) /_/ /_/ / / /  
\___\_\__,_/_/\___/_/|_/____/\__/\__,_/_/_/   
                                              
EOF

echo "Welcome to Quickstall. A quick script to install a dedicated flavor of Kali Linux"
echo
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

required_everythig_bytes=60000000000 #60Gb
required_large_bytes=26000000000 #26Gb
required_default_bytes=20000000000 #20Gb
required_headless_bytes=20000000000


check_everything_storage_size(){
    if (( storage_size < required_everythig_bytes )); then
        echo "Not enough storage!"
        exit 1
    fi
}

check_large_storage_size(){
    if (( storage_size < required_bytes )); then
        echo "Not enough storage!"
        exit 1
    fi
}

check_default_storage_size(){
    if (( storage_size < required_default_bytes )); then
        echo "Not enough storage!"
        exit 1
    fi
}

check_headless_storage_size(){
    if (( storage_size < required_headless_bytes )); then
        echo "Not enough storage!"
        exit 1
    fi
}
    metapackages=(default,
    large,
    everything,
    headless
    )
    
    echo
    echo "Availale Metapackages: " ${metapackages[@]}
    read -p "Choose Kali Metapackage: " choice
    echo
    
    if [ $choice == "everything" ]; then
        check_everything_storage_size
        echo "$rootpw" | sudo -S apt install kali-linux-everything -y;
    elif [ $choice == "large" ]; then
        check_large_storage_size
        echo "$rootpw" | sudo -S apt install kali-linux-large -y;
    elif [ $choice == "default" ]; then
        check_default_storage_size
        echo "$rootpw" | sudo -S apt install kali-linux-default -y;
    elif [ $choice == "headless" ]; then
        check_headless_storage_size
        echo "$rootpw" | sudo -S apt install kali-linux-headless -y;
    else
        echo "Exiting program"
    fi


echo "Cleaning Up..."
cd ../ && rm -rf quickstall/