#! /bin/bash

count=10  #there should be no space between the variable and the value.
	  #count = 10 doesnt work count= 10 doesnt work and so on .
count=11
if [ $count -eq 10 ]  #here you need to use the $ symbol to use the variable.
then
	echo "the condition is true"
elif (( $count <=9 ))
then
	echo "the second condition is false"
else
	echo "the third condition is false"
fi
