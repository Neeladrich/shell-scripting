#!/bin/bash
echo " Menu options "
echo ---------------
echo "1. Display date"
echo "2. Display calendar"
echo "3. Display working directory"
echo "4. Display uptime"
echo "5. Exit"
echo "------------"
read -p "enter your option:" option 
case $option in
	1)
		date
		;;
	2)
		cal
		;;
	3)
		pwd
		;;
	4)
		uptime
		;;
	5)
		echo "existing program"
		exit 0
		;;
	*)
		echo " invalid option:$option please enter a number between 1 and 5"
esac
