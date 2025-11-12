#!/bin/bash

start=0
num=10


while [[ $start -le $num ]]
do
	echo "$start"
	((start++))
done
