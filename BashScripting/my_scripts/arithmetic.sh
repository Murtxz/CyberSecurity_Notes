#! /bin/bash
echo "enter two numbers : "
read num1
read num2

let multiply=$num1*$num2
echo "Multiplying $num1 and $num2:"
echo "$multiply"

echo "directly finding the sum : $(($num1+$num2))"
