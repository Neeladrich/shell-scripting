#!/bin/bash
# writing weeks code
read -p "enter day value: " day
case $day in
	monday | tuesday | wednesday | thursday | friday)
		echo " this is week day you need to go office "
		;;
		saturday | sunday)
		echo " this is weekend go to oyo"
		;;

esac
