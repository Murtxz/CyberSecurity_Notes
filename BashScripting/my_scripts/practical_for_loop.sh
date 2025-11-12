#! /bin/bash
#getting values from a file arrays.txt
FILE="/home/murtxz/Desktop/CyberSecurity/BashScripting/arrays.txt"

for item in $(cat $FILE)
do
	echo "$item"
done
