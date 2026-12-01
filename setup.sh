#!/bin/bash

# This script creates multiple users based on an array of usernames.
#
# Username array
usernames=("atanaka" "alee" "rpatel")


for username in "${usernames[@]}"
do
    sudo userdel "$username" 
    rm -rf "/home/$username"
    sudo useradd -m "$username"
done
mkdir /home/atanaka/homework
mkdir /home/alee/homework
mkdir /home/rpatel/homework
mkdir /home/atanaka/projects
mkdir /home/alee/projects
mkdir /home/rpatel/projects
touch /home/atanaka/homework/homework1
touch /home/alee/homework/homework/homework1
touch /home/rpatel/homework/homework/homework1

echo "Successfully created users"