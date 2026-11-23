#!/bin/bash

# This script creates multiple users based on an array of usernames.
#
# Username array
usernames=("atanaka" "alee" "rpatel")


for username in "${usernames[@]}"
do
    sudo userdel "$usernasme" 
    rm -rf "/home/$username"
    sudo useradd -m "$username"
done
mkdir "homework" 
echo "Successfully created users"