
#!/bin/bash

# This script consists of system monitoring tasks.

#---------------------------------------------------------------
# Menu

menu(){
    echo "================================================"
    echo "          System Health Monitoring"
    echo "================================================"
    echo "1. Check CPU Load"
    echo "2. Check Memory Usage"
    echo "3. Check Disk Usage"
    echo "4. View Top Resource-Consuming Processes"
    echo "5. Check System Uptime"
    echo "6. Generate Complete Health Report"
    echo "7. Return to Main Menu"
    echo "================================================"
}

#---------------------------------------------------------------
# User Input

user_input(){
    read -r -p "Enter the task you want to perform: " action
}

#---------------------------------------------------------------
# Functions
cpu_load(){
    echo "========== CPU Load Information =========="

    load_average=$(uptime | awk -F 'load average: ' '{print $2}')

    echo "CPU Load Information: $load_average"
    echo "CPU One Minute Load: $(echo "$load_average" | cut -d ',' -f1)"
    echo "CPU 5 Minutes Load Average: $(echo "$load_average" | cut -d ',' -f2)"
    echo "CPU 15 Minutes Load Average: $(echo "$load_average" | cut -d ',' -f3)"
    sleep 3s
}

memory_usage(){
    echo "============ Memory Usage Information ============"

    memory_info=$(free -h | awk '/^Mem:/ {print $2, $3, $7}')

    total_memory=$(echo "$memory_info" | awk '{print $1}')
    used_memory=$(echo "$memory_info" | awk '{print $2}')
    available_memory=$(echo "$memory_info" | awk '{print $3}')

    echo "Total Memory     : $total_memory"
    echo "Used Memory      : $used_memory"
    echo "Available Memory : $available_memory"
    sleep 3s

}


disk_usage(){
    echo "=================================================="
    echo "              Disk Usage Monitoring"
    echo "=================================================="

    disk_info=$(df -hT -x tmpfs -x devtmpfs | awk 'NR>1 {
        gsub("%","",$6)
        print $1, $2, $3, $4, $5, $6, $7
    }')

    while read -r filesystem file_type disk_space used_disk available_disk usage_percentage mount_point
    do
        echo ""
        echo "Filesystem          : $filesystem"
        echo "Filesystem Type     : $file_type"
        echo "Total Disk Space    : $disk_space"
        echo "Used Disk Space     : $used_disk"
        echo "Available Disk Space: $available_disk"
        echo "Usage Percentage    : $usage_percentage%"

        if (( usage_percentage >= 85 )); then
            echo "Disk Status         : CRITICAL"
        elif (( usage_percentage >= 70 )); then
            echo "Disk Status         : WARNING"
        else
            echo "Disk Status         : NORMAL"
        fi

        echo "Mounted On          : $mount_point"
        echo "--------------------------------------------------"

    done <<< "$disk_info"
    sleep 3s

}

resource_consuming(){
    echo "================== Top Resource Consuming Processes =================="

    echo ""
    echo "========== Top CPU-Consuming Processes =========="
    ps aux --sort=-%cpu | head -n 6

    echo ""
    echo "========== Top Memory-Consuming Processes =========="
    ps aux --sort=-%mem | head -n 6
    sleep 3s

}
system_uptime(){
    echo "========== System Uptime Information =========="
    echo "System Uptime : $(uptime -p) "
    sleep 3s

}

health_report(){
    echo "================================================"
    echo "             COMPLETE SYSTEM HEALTH REPORT"
    echo "================================================"

    cpu_load

    memory_usage

    disk_usage

    resource_consuming

    system_uptime

    echo "================================================"
    echo "          HEALTH REPORT COMPLETED"
    echo "================================================"
    sleep 3s
}
return_to_main(){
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
            cpu_load
            ;;
        2)
            memory_usage
            ;;
        3)
            disk_usage
            ;;
        4)
            resource_consuming
            ;;
        5)
            system_uptime
            ;;
        6)
            health_report
            ;;
        7)
            return_to_main
            ;;
        *)
            echo "Invalid input! Please enter a number between 1 and 7."
            ;;
    esac
done

