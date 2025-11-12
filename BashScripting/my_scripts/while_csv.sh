#!/bin/bash

while IFS="," read f1 f2 f3
do
	echo $f1
	echo $f2
	echo $f3
done < info.csv
echo "now only accessing the game name : "
while IFS="," read f1 f2 f3
do
	echo $f3
done < info.csv
echo "enhanced csv read without first row : "
cat info.csv | awk 'NR!=1 {print}' | while IFS=","  read f1 f2 f3
do 
	echo $f2
	echo $f3
done
