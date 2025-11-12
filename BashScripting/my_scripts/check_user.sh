#!/bin/bash

#check for root user

if [[ $UID -eq 0 ]]
then
	echo "you are root"
else
	echo "you are a regular user"
fi

