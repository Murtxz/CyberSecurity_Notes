#!/bin/bash

read -p "enter the site you want to check connection to : " site
ping -c 1 $site
sleep 5s
if [[ $$? -eq 0 ]]
then
	echo "connected successfully"
else
	echo "error : couldnt connect"
fi
