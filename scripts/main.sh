#!/bin/bash
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
#the file which is the starting point and configure all the files

echo "====================Welcome To Linux System Admini Tool Kit===================="

echo ""
menu(){
    echo "================================================"
    echo "       Linux System Administration Toolkit"
    echo "================================================"
    echo "1. User Management"
    echo "2. Permission Management"
    echo "3. Backup Management"
    echo "4. System Information"
    echo "5. System Health Monitoring"
    echo "6. Service Management"
    echo "7. Exit"
    echo "================================================"
}
input_taking(){
echo ""
read -p  "Choose an option:  " task
echo ""
}
#------------------------------------defining the file path---------------------------------------------

user_management="$PROJECT_DIR/scripts/users/user_management.sh"
permission_management="$PROJECT_DIR/scripts/permissions/permission_management.sh"
backup_management="$PROJECT_DIR/scripts/backup/backup_management.sh"
system_info="$PROJECT_DIR/scripts/system/system_info.sh"
health_check="$PROJECT_DIR/scripts/monitoring/health_check.sh"
service_management="$PROJECT_DIR/scripts/services/service_management.sh"

#=========================================file accessing=================================================
task=0
while (($task != 7))
do
	menu
	input_taking
	case "$task" in 
		1)
			if [ -f "$user_management" ]; then
					bash "$user_management" 
			else 
				echo "Error :file not found at $user_management"
			fi
			;;
		2)  
			if [ -f "$permission_management" ]; then
				bash "$permission_management"
			else 
				echo "Error : file not found at $permission_management"
			fi
			;;
		3)
			if [ -f "$backup_management" ]; then
					bash "$backup_management"
			else
				echo "Error : file not found at $backup_management"
			fi	
			;;
		4)	
			if [ -f "$system_info" ];
			then
				bash "$system_info"
			else
				echo "Error :file not found at $system_info"
			fi
			;;
		5)	if [[ -f "$health_check" ]];
                	then
                        	bash "$health_check"
               		 else
                        	echo "Error :file not found at $health_check"
                	fi
                	;;
		6)	if [ -f "$service_management" ];
        	        then
                	        bash "$service_management"
                	else
                        	echo "Error :file not found at $service_management"
               		 fi
              		  ;;
		7)
   			 echo "Thank you for using Linux System Administration Toolkit!"
   			 exit 0
   			 ;;
		*)
			echo "Inavlid option please Enter between 1 to 7 "
	esac

done
