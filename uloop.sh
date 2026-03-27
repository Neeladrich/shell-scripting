#!/bin/bash
# writing script for untill loop
read -p " enter value: " num
echo " counting up " 
until [ $num -gt 10 ]
do
	echo " $num "
	(( num ++ ))
done

echo " counting done "
