
#!/bin/bash

# Responsible for managing local Linux user accounts.

echo "========================================================"
echo "                 USER MANAGEMENT"
echo "========================================================"

# Display the user management menu
user_menu() {
    echo "========== USER MENU =========="
    echo "
1. Create a User
2. List Users
3. Check User Details
4. Delete a User
5. Lock User Account
6. Unlock User Account
7. Change User Password
8. Return to Main Menu
"
}

# Take menu input
user_input() {
    read -r -p "Choose an option: " choice
}

# Main menu loop
while true
do
    user_menu
    user_input

    case "$choice" in

        # 1. Create a User
        1)
            read -r -p "Enter the username: " USERNAME

            if [[ -z "$USERNAME" ]]; then
                echo "Username cannot be empty."

            elif id "$USERNAME" &>/dev/null; then
                echo "User already exists."

            elif sudo useradd "$USERNAME"; then
                echo "User successfully created."

            else
                echo "Failed to create the user."
            fi
            ;;

        # 2. List Users
        2)
            echo "Listing users..."
            echo "Usernames:"
            cut -d: -f1 /etc/passwd
            ;;

        # 3. Check User Details
        3)
            echo "1. Display all user details"
            echo "2. Display individual user details"

            read -r -p "Choose an option (1/2): " selecting

            if [[ "$selecting" == "1" ]]; then
                echo "All user details:"
                cat /etc/passwd

            elif [[ "$selecting" == "2" ]]; then
                read -r -p "Enter the username: " details

                if id "$details" &>/dev/null; then
                    echo "Details of $details:"
                    id "$details"
                    getent passwd "$details"
                else
                    echo "User does not exist."
                fi

            else
                echo "Invalid option."
            fi
            ;;

        # 4. Delete a User
        4)
            read -r -p "Enter the username to delete: " USER_DELETING

            if [[ -z "$USER_DELETING" ]]; then
                echo "Username cannot be empty."

            elif ! id "$USER_DELETING" &>/dev/null; then
                echo "User does not exist."

            else
                read -r -p "Are you sure you want to delete $USER_DELETING? (y/n): " confirm

                if [[ "$confirm" == "y" || "$confirm" == "Y" ]]; then

                    if sudo userdel "$USER_DELETING"; then
                        echo "User successfully deleted."
                    else
                        echo "Failed to delete the user."
                    fi

                elif [[ "$confirm" == "n" || "$confirm" == "N" ]]; then
                    echo "User deletion cancelled."

                else
                    echo "Invalid confirmation."
                fi
            fi
            ;;

        # 5. Lock User Account
        5)
            read -r -p "Enter the username to lock: " LOCK_USER

            if id "$LOCK_USER" &>/dev/null; then
                if sudo usermod -L "$LOCK_USER"; then
                    echo "User account successfully locked."
                else
                    echo "Failed to lock the account."
                fi
            else
                echo "User does not exist."
            fi
            ;;

        # 6. Unlock User Account
        6)
            read -r -p "Enter the username to unlock: " UNLOCK_USER

            if id "$UNLOCK_USER" &>/dev/null; then
                if sudo usermod -U "$UNLOCK_USER"; then
                    echo "User account successfully unlocked."
                else
                    echo "Failed to unlock the account."
                fi
            else
                echo "User does not exist."
            fi
            ;;

        # 7. Change User Password
        7)
            read -r -p "Enter the username: " P_USER

            if id "$P_USER" &>/dev/null; then
                sudo passwd "$P_USER"
            else
                echo "User does not exist."
            fi
            ;;

        # 8. Return to Main Menu
        8)
            echo "Returning to Main Menu..."
            break
            ;;

        # Invalid option
        *)
            echo "Invalid option. Please select 1-8."
            ;;
    esac

done

