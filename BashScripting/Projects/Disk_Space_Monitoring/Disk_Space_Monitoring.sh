#!/bin/bash
#monitoring free disk space:
#my os is on sda 6 so im gonna monitor the sda6 partition

FREE_SPACE=$(df -H | grep "sda6" | awk '{print $5}' | tr -d %)

#setting the threshold
TH=90

if [[ $FREE_SPACE -ge $TH ]]
then
	echo "WARNING! Space is running LOW!"
else
	echo "Space is Enough - $FREE_SPACE"
fi


