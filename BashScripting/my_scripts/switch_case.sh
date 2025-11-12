#! /bin/bash

echo "select from the following options"
echo "a : list directory elements"
echo "b : list date" 
echo "c : list current directory and detailed list"

read choice

case $choice in 
	a) ls;;
	b) date;;
	c)
		echo "today's date is :"
		date
		echo "detailed list of the directory"
		ls -ltr;;
	*) echo "invalid input"
esac

