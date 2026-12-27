
#!/bin/bash

# This script displays Linux system information.

#---------------------------------------------------------------
# Menu

menu(){
    sleep 2s
    echo ""
    echo "========================================================"
    echo "                  System Information"
    echo "========================================================"
    echo "1. Display Operating System Information"
    echo "2. Display Hostname Information"
    echo "3. Display Kernel Information"
    echo "4. Display CPU Information"
    echo "5. Display Memory Information"
    echo "6. Display Disk Information"
    echo "7. Display System Uptime"
    echo "8. Display All System Information"
    echo "9. Return to Main Menu"
    echo "========================================================"
}

#---------------------------------------------------------------
# User Input

user_input(){
    read -r -p "Enter the action you want to perform: " action
}

#---------------------------------------------------------------
# Option 1: Operating System Information

os_info(){
    echo ""
    echo "========== Operating System Information =========="
    grep -E '^(NAME|VERSION|ID|PRETTY_NAME)=' /etc/os-release
}

#---------------------------------------------------------------
# Option 2: Hostname Information

host_info(){
    echo ""
    echo "========== Hostname Information =========="
    echo "Hostname of your server: $(hostname)"
}

#---------------------------------------------------------------
# Option 3: Kernel Information

kernel_info(){
    echo ""
    echo "========== Kernel Information =========="
    echo "Kernel Version: $(uname -r)"
}

#---------------------------------------------------------------
# Option 4: CPU Information

cpu_info(){
    echo ""
    echo "========== CPU Information =========="
    echo "CPU Model: $(lscpu | grep -E '^ *Model name:')"
    echo "CPU Architecture: $(lscpu | grep -E '^Architecture:')"
    echo "Available Processing Units: $(nproc)"
    echo "Cores per Socket: $(lscpu | grep -E '^ *Core\(s\) per socket:')"
}

#---------------------------------------------------------------
# Option 5: Memory Information

memory_info(){
    echo ""
    echo "========== Memory Information =========="
    echo "RAM Information: $(free -h | grep "^Mem:")"
    echo "Swap Information: $(free -h | grep "^Swap:")"
}

#---------------------------------------------------------------
# Option 6: Disk Information

disk_info(){
    echo ""
    echo "========== Disk Information =========="
    df -hT
}

#---------------------------------------------------------------
# Option 7: System Uptime

system_uptime(){
    echo ""
    echo "========== System Uptime Information =========="
    uptime -p
}

#---------------------------------------------------------------
# Option 8: Full System Information

full_system_info(){
    echo ""
    echo "========== Full System Information =========="

    os_info
    host_info
    kernel_info
    cpu_info
    memory_info
    disk_info
    system_uptime
}

#---------------------------------------------------------------
# Option 9: Return to Main Menu

return_main_menu(){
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
            os_info
            ;;
        2)
            host_info
            ;;
        3)
            kernel_info
            ;;
        4)
            cpu_info
            ;;
        5)
            memory_info
            ;;
        6)
            disk_info
            ;;
        7)
            system_uptime
            ;;
        8)
            full_system_info
            ;;
        9)
            return_main_menu
            ;;
        *)
            echo "Invalid input! Please select 1-9."
            ;;
    esac
done

