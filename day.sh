#!/bin/bash
read -p "enter the requested day:" day
case $day in
	Monday | Tuesday | Wednesday | Thursday | Friday)
		echo " you entered day is week day"
		;;
	Saturday | Sunday)
		echo " you entered day is weekend day "
		;;
	*)
		echo " invalid day " 
esac
