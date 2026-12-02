#!/bin/bash

# This script creates multiple users based on an array of usernames.
#
# Username array
# This script creates directroies for 3 users
usernames=("atanaka" "alee" "rpatel")


for username in "${usernames[@]}"
do
    sudo userdel "$username" 
    rm -rf "/home/$username"
    sudo useradd -m "$username"
done
echo "Creating homework directories"
mkdir /home/atanaka/homework
mkdir /home/alee/homework
mkdir /home/rpatel/homework
mkdir /home/atanaka/projects
mkdir /home/alee/projects
mkdir /home/rpatel/projects
touch /home/atanaka/homework/homework1 
echo 'My Answers' > /home/atanaka/homework/homework1
ln /home/atanaka/homework/homework1 /home/alee/homework/homework1
ln -s /home/atanaka/homework/homework1 /home/rpatel/homework/homework1
cat /home/atanaka/homework/homework1
cat /home/alee/homework/homework1
cat /home/rpatel/homework/homework1
echo "Successfully created users"

