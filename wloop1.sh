#!/bin/bash
# example script for to read the content in my file 
read -p " enter file name here:" file
echo "display file content"
while IFS= read -r line
do
	echo " $line "
done<$file
