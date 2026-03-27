#!/bin/bash
sum() {
	local num1="$1"
	local num2="$2"
	local total=$((num1+num2))
	echo "sum of the $num1 and $num2 is: $total"
}
read -p "enter first number: " first
read -p "enter second number: " second
sum $first $second
