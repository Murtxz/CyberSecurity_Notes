#!/bin/bash

function greet {
	echo "hello wassup?"
}
function add {
	local n1=$1
	local n2=$2
	let sum=$n1+$n2
	echo "The sum is $sum"
}

echo "calling the function three times"

greet
greet
echo "adding the numbers 1 and 5 using a function : "
add 1 5
