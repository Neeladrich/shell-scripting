#!/bin/bash
echo " writing code for multiplication"
read -p "enter starting number:" start
read -p "enter ending number:" end

for (( i=start; i<=end; i++))
do
	echo "multiple table for $i :"
	for (( j=start; j<=end; ++j))
	do
		echo "$i * $j = $((i*j))"
	done
echo "---------------------------------"
done
