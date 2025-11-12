#! /bin/bash

array=(1 2 3 "hello" 5 6 7)

echo "${array[0]}"
echo "${array[1]}"
echo "${array[3]}"

echo "printing all the values using *:"
echo "${array[*]}"

echo "getting 4 values starting from index 1"
echo "${array[*]:1:4}"
echo "updating array"
array+=("gaysex")
echo "displaying the full array : ${array[*]}"
echo "creating associative array"
declare -A ass_arr
ass_arr=(["name"]="John" ["age"]=24)
echo "${ass_arr[name]}"
echo "${ass_arr[age]}"
