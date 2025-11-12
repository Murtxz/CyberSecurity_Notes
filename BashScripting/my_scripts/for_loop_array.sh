#! /bin/bash

arr=(1 2 4 hello bash)
length=${#arr[*]}

for((i=0;i<$length;i++))  #double parentheses required for arithmetic operators
do
	echo "element : ${arr[$i]}"
done
