#!/bin/bash
user_name() {
	local user="$1"
	echo " hello mr.$user we are now learning functions in shell scripting"
}
read -p " enter your name here: " name
user_name "$name"
