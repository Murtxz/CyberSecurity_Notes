#!/bin/bash

#storing the free space value in the variable FREE_SPACE
# var_name=$(cmd) to store the value of a command in a variable
FREE_SPACE=$(free -mt | grep "Total" | awk '{print$4}')

#setting a threshold value which is the minimum amount of ram which should be available
TH=1000

#Give warning if RAM is less than the threshold value:

if [[ $FREE_SPACE -lt $TH ]]
then
	echo "WARNING RAM is is running Low!"
else
	echo "RAM Is sufficient. - $FREE_SPACE"
fi
