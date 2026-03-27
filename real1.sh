#!/bin/bash
# function to add user
add_user() {
	local username="$1"
	sudo useradd -m "$username"
	 if [ $? -eq 0 ]; then
        echo "user $username added successfully"
         else
                echo "faild to add user $username"
         fi
}

#function for to delete user
delete_user() {
	local username="$1"

	 sudo userdel -r "$username"
	 if [ $? -eq 0 ]; then 
	echo "user $username deleted successfully"
	 else
		echo "invalid user"
	 fi
}

# function to list all users
list_users() {
	local users=$(cut -d: -f1 /etc/passwd)
	echo "list all usres"
	echo "$users"


}
 
# main logic for this code

while true;
do

echo "choose an option"
echo "1. add user"
echo "2. delete user"
echo "3. list all users"
echo "4. exit"
read -p "enter your choice:" choice
if [ -z "$choice"]; then
	echo "no option choosed with in 5 seconds"
fi

case $choice in
	1)
		read -p "enter username:" username
		add_user "$username"
		;;
	2)
		read -p " enter username to delete:" username
		read -p " Are you sure you want to delete the user yes / no :" desision
		if [ $desision="yes" ]; then
		delete_user "$username"
	        else
		echo " No problem ! leave it"
		fi
	
		;;
	3)
		list_users
		;;
	4)
		echo " existing "
		break
		;;
	*)
		echo "invalid choice existing"
esac
done
