#!/bin/bash
echo " write your name :"
echo " Note - type exit for quite "

while :
do
	read -p " Name: " name
	if [ "$name" = "exit" ]; then
		break
	fi
	echo " Hi $name your name registred "
done

echo " you are existed "
