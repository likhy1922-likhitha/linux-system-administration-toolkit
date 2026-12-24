#!/bin/bash
#handling the permissions over here!

echo "======================================================"
echo "			Permission Mangament                "
echo "======================================================"

permission_menu(){

echo "
1.View file Permissions.
2.Change the file Permissions.
3.Change the file Ownership.
4.Change the GroupOwnership.
5.Check the file details.
6.Return the Main Menu.
"
}

permission_input(){
read -p "Please enter your choice here: " choice
}

success_condition(){
if [[ "$aor" == "+" || "$aor" == "-" || "$aor" == "=" ]];then
	 if chmod "$type$aor$permission" "$pfile_name"; then
        	echo "Permissions updated successfully."
    	else
        	echo "Failed to change permissions."
    	fi
else
	echo "Invalid permission operation." 
fi
}
#-------------------------------------------------------------------------------------
#option-1
View_file(){
read -p "Enter the name of the file ,which you want to see the permissions: " vfile_name
	if [[ -z "$vfile_name" ]];then
		echo "please filename cannot be empty"
	elif [[ -e "$vfile_name" ]];then
		ls -ltr "$vfile_name"
	else
		echo "File or directory does not exist."
	fi
}

#option-2
Change_file_permissions(){
read -p "Enter the file name : " pfile_name
View_file
read -p "Enter the permission to whom want to assign(u/g/o/all) : " type
read -p "Enter want permission want to assign(r/x/w): " permission
read -p "Want to add the permission or remove or have the same permissons(+/-/=): " aor

if [[ -z "$pfile_name" || -z "$type" || -z "$permission" || -z "$aor" ]]; then
	echo "Filename or permission type or permission cannot be empty" 
elif [[ -e "$pfile_name" && ("$type" == "u" || "$type" == "g" || "$type" == "o" || "$type" == "a") && ("$permission" == "r" || "$permission" == "w" || "$permission" == "x") && ( "$aor" == "+" || "$aor" == "-" || "$aor" == "=" ) ]]; then
	success_condition

else
	echo "Please Enter the correct values."
fi
}

#option -3
Change_file_ownership(){
read -p "Enter the file name : " ofile_name
read -p "Enter the newowner name : " user

if [[ -z "$ofile_name" || -z "$user" ]]; then
        echo "Filename or ownername cannot be empty.Please check once and try again."
elif [[ ! -e "$ofile_name" ]]; then
    echo "File does not exist."
elif ! id "$user" &>/dev/null; then
    echo "User does not exist."
else
    if sudo chown "$user" "$ofile_name"; then
        echo "File ownership changed successfully."
    else
        echo "Failed to change file ownership."
    fi
fi
}

#option- 4
Change_group_ownership(){
read -p "Enter the group name :  " group
read -p "Enter the file name : " gfile_name
if [[ -z "$gfile_name" || -z "$group" ]]; then
	echo "File name and group name cannot be empty please enter the details."
elif [[ ! -e "$gfile_name" ]]; then
    echo "File does not exist."
elif ! getent group "$group" &>/dev/null; then
    echo "Group does not exist."

elif sudo chgrp "$group" "$gfile_name" ; then
	echo "Successfully group Ownership is  changed!"
else
	echo "Failed to change group ownership."
	echo "Please Try Again!" 
fi
}
#option-5
Check_file_details(){
read -p "Enter the File Name : " dfile_name
if [[ -z "$dfile_name" ]]; then
	echo "filename cannot be empty."
elif [[ -e "$dfile_name" ]]; then
	echo "Checking the file Details .................."
	stat -- "$dfile_name"
else
	echo "Please Enter the correct Details."
fi

}

#option-6
Return_to_main_menu(){
echo "Returning to the menu!"
}

#---------------------------------------------------------------------------------------
while true
do
	permission_menu
	permission_input
		case "$choice" in
			1) 
				echo "viewing your file Permissions."
				View_file
				;;
			 2)
                                echo "Change file permissions"
				Change_file_permissions
                                ;;
			 3)
                                echo "Change file ownership"
				Change_file_ownership
                                ;;
			 4)
                                echo "Change group ownership"
				Change_group_ownership
                                ;;
			 5)
                                echo "Check file details"
				Check_file_details
                                ;;
			 6)
                                echo "Return to main menu"
				Return_to_main_menu
				break
                                ;;
			*)
    				echo "Invalid choice. Please select 1-6."
   				;;
		esac
done
