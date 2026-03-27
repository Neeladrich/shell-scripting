#!/bin/bash
#writing code for whileloop counting down
read -p " enter your counter starting number:" start
echo " counting down: "
while [ $start -lt 10 ]
do
	echo " $start "
	((start ++ ))
done
