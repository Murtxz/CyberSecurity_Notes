#! /bin/bash

var="Hey Wassupp!!"

echo "string is : $var"
echo "lengh is ${#var}"
echo "UPPER CASE : ${var^^}"
echo "lower case : ${var,,}"
replace="${var/Hey/Helloo}"
echo "After replacement : $replace"
slice=${var:4:7}
echo "extracting the portion 'wassupp' from the string"
echo "$slice"
