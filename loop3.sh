#!/bin/bash
echo " writing a script for sequence of numbers"
echo "----------------------------------"
read -p " enter starting value:" start
read -p " enter ending value:" end
for (( i=start; i<=end; i++))
do
	echo "iteration : $i"
done
