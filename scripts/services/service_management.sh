
#!/bin/bash

# This script manages Linux system services.

#---------------------------------------------------------------
# Menu

menu(){
    echo "================================================"
    echo "             Service Management"
    echo "================================================"
    echo "1. List All Services"
    echo "2. Check Service Status"
    echo "3. Start a Service"
    echo "4. Stop a Service"
    echo "5. Restart a Service"
    echo "6. Enable a Service at Boot"
    echo "7. Disable a Service at Boot"
    echo "8. Return to Main Menu"
    echo "================================================"
}

#---------------------------------------------------------------
# User Input

user_input(){
    read -r -p "Enter the task you want to perform: " action
}

#---------------------------------------------------------------
# List All Running Services

all_Services(){
    echo "========== Running Services =========="
    systemctl list-units --type=service --state=running --no-pager
    sleep 2s
}

#---------------------------------------------------------------
# Check Service Status

service_Status(){
    read -r -p "Enter the service name: " service

    if [[ -z "$service" ]]; then
        echo "Service name cannot be empty."
        return
    fi

    echo "========== Status of $service =========="
    systemctl status "$service" --no-pager

    echo ""
    echo "Service Active State:"
    systemctl is-active "$service"
    sleep 2s

}

#---------------------------------------------------------------
# Start a Service

start_Services(){
    read -r -p "Enter the Service Name: " service

    if [[ -z "$service" ]]; then
        echo "Service name cannot be empty."
        return
    fi

    if sudo systemctl start "$service"; then
        echo "Successfully started $service!"
    else
        echo "Failed to start $service."
    fi
   sleep 2s

}

#---------------------------------------------------------------
# Stop a Service

stop_Services(){
    read -r -p "Enter the Service Name: " service

    if [[ -z "$service" ]]; then
        echo "Service name cannot be empty."
        return
    fi

    if sudo systemctl stop "$service"; then
        echo "Successfully stopped $service!"
    else
        echo "Failed to stop $service."
    fi
   sleep 2s
}

#---------------------------------------------------------------
# Restart a Service

restart_Services(){
    read -r -p "Enter the Service Name: " service

    if [[ -z "$service" ]]; then
        echo "Service name cannot be empty."
        return
    fi

    if sudo systemctl restart "$service"; then
        echo "Successfully restarted $service!"
    else
        echo "Failed to restart $service."
    fi
   sleep 2s
}

#---------------------------------------------------------------
# Enable Service at Boot

Service_boot(){
    read -r -p "Enter the Service Name: " boot

    if [[ -z "$boot" ]]; then
        echo "Service name cannot be empty."
        return
    fi

    if sudo systemctl enable "$boot"; then
        echo "$boot is successfully enabled at boot!"
    else
        echo "Failed to enable $boot."
    fi
    sleep 2s
}

#---------------------------------------------------------------
# Disable Service at Boot

Disable_boot(){
    read -r -p "Enter the Service Name: " disable_boot

    if [[ -z "$disable_boot" ]]; then
        echo "Service name cannot be empty."
        return
    fi

    if sudo systemctl disable "$disable_boot"; then
        echo "$disable_boot is successfully disabled at boot!"
    else
        echo "Failed to disable $disable_boot."
    fi
   sleep 2s

}

#---------------------------------------------------------------
# Return to Main Menu

return_menu(){
    echo "Returning to Main Menu."
    exit 0
}

#---------------------------------------------------------------
# Main Menu Loop

while true
do
    menu
    user_input

    case "$action" in
        1)
            all_Services
            ;;
        2)
            service_Status
            ;;
        3)
            start_Services
            ;;
        4)
            stop_Services
            ;;
        5)
            restart_Services
            ;;
        6)
            Service_boot
            ;;
        7)
            Disable_boot
            ;;
        8)
            return_menu
            ;;
        *)
            echo "Invalid input! Please select a number between 1 and 8."
            ;;
    esac
done

