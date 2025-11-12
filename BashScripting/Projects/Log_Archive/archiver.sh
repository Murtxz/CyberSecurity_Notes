#!/bin/bash
#VERSION : 1
#DATE : Oct 18 2025

#variables
BASE=/home/murtxz/Desktop/CyberSecurity/BashScripting/Projects/Log_Archive/files_to_archive/
DAYS=10
DEPTH=1
RUN=0

#Check if the directory exists
if [[ ! -d $BASE ]]
then
	echo "directory does not exist !"
	exit 1
else
	echo "Directory found"
fi

#create archive folder if it doesnt exist
if [[ ! -d $BASE/archived ]]
then
	mkdir $BASE/archived
fi

#Find list of files larger than 1MB, well use a for loop for this so that we can apply the operation on each file found using the find command

for i in `find $BASE -maxdepth $DEPTH -type f -size +1M`
do
	if [[ $RUN -eq 0 ]]
	then
		echo "[$(date "+%Y-%m-%d %H:%M:%S")] archiving $i ==> $BASE/archived"
		gzip $i || exit 1
		mv $i.gz $BASE/archived || exit 1
	fi
done
