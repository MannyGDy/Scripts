#!/bin/bash
for line in $(cat hosts.txt); do
	ip=$line
	password="vagrant"
	echo $password
	sshpass -p "$password" ssh-copy-id -o StrictHostKeyChecking=no "vagrant@$ip"
done
