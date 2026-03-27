#!/bin/bash

# -------- Function to add user --------
add_user() {
    local username="$1"

    # Check if user exists
    if id "$username" &>/dev/null; then
        echo "User '$username' already exists."
        return
    fi

    # Add user with home directory
    sudo adduser -m "$username"

    if [ $? -eq 0 ]; then
        echo "User '$username' added successfully."
    else
        echo "Failed to add user '$username'."
    fi
}

# -------- Function to delete user --------
delete_user() {
    local username="$1"

    # Check if user exists
    if ! id "$username" &>/dev/null; then
        echo "User '$username' does not exist."
        return
    fi

    # Delete user and home directory
    sudo deluser -r "$username" &>/dev/null

    if [ $? -eq 0 ]; then
        echo "User '$username' deleted successfully."
    else
        echo "Failed to delete user '$username'."
    fi
}

# -------- Function to list all users --------
list_users() {
    echo "List of all users:"
    cut -d: -f1 /etc/passwd
}

# -------- Main Menu --------
echo "Choose an option:"
echo "1. Add user"
echo "2. Delete user"
echo "3. List all users"
read -p "Enter your choice: " choice

case $choice in
    1)
        read -p "Enter username to add: " username
        add_user "$username"
        ;;
    2)
        read -p "Enter username to delete: " username
        delete_user "$username"
        ;;
    3)
        list_users
        ;;
    *)
        echo "Invalid choice, exiting."
        ;;
esac

