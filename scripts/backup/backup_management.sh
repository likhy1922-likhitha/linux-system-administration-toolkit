
#!/bin/bash

# This script manages the backup tasks.

#---------------------------------------------------------------
# Independent folder structure

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$(dirname "$SCRIPT_DIR")")"
BACKUP_DIR="$PROJECT_DIR/backups"

# Create backup directory if it doesn't exist
mkdir -p "$BACKUP_DIR"

#---------------------------------------------------------------
# User input function

user_input(){
    read -r -p "Enter the task you want to perform: " choice
    echo ""
}

#---------------------------------------------------------------
# Menu function

menu(){
    echo ""
    echo "==================================="
    echo "          Backup Management"
    echo "==================================="
    echo "1. Create a compressed backup"
    echo "2. List available backups"
    echo "3. Restore a backup"
    echo "4. Delete a backup"
    echo "5. Return to Main Menu"
    echo "==================================="
}

#---------------------------------------------------------------
# Option 1: Create compressed backup

compressed_backup(){

    read -r -p "Enter the file or directory path: " source_path
    echo ""

    if [[ -z "$source_path" ]]; then
        echo "Path cannot be empty."

    elif [[ ! -e "$source_path" ]]; then
        echo "File or directory does not exist."

    else
        echo "Valid path. Ready to create backup."

        file_name=$(basename "$source_path")
        timestamp=$(date +"%Y%m%d_%H%M%S")
        backup_name="${file_name}_${timestamp}.tar.gz"
        backup_path="${BACKUP_DIR}/${backup_name}"

        echo "Backup name: $backup_name"

        if tar -czvf "$backup_path" "$source_path"; then
            echo "Backup created successfully!"
        else
            echo "Backup creation failed!"
        fi
    fi
}

#---------------------------------------------------------------
# Option 2: List available backups

available_backups(){

    echo "Listing all available backups."

    list=$(find "$BACKUP_DIR" -maxdepth 1 -type f -name "*.tar.gz")

    if [[ -z "$list" ]]; then
        echo "No backup available right now."
    else
        printf '%s\n' "$list"
        echo "All backups are listed successfully!"
    fi
}

#---------------------------------------------------------------
# Option 3: Restore backup

restoring_backup(){

    echo "Current available backups are:"
    available_backups

    read -r -p "Enter the backup filename to restore: " restore_name_path
    echo ""

    if [[ -z "$restore_name_path" ]]; then
        echo "Backup filename cannot be empty."

    elif [[ "$restore_name_path" == */* ]]; then
        echo "Please enter only the backup filename."

    else
        restore_path="$BACKUP_DIR/$restore_name_path"

        if [[ ! -f "$restore_path" ]]; then
            echo "Backup file does not exist."

        else
            read -r -p "Enter the destination directory: " destination_name
            echo ""

            if [[ -z "$destination_name" ]]; then
                echo "Destination cannot be empty."

            else
                if mkdir -p "$destination_name"; then

                    if [[ -d "$destination_name" ]]; then

                        if tar -xzvf "$restore_path" -C "$destination_name"; then
                            echo "Backup restored successfully!"
                        else
                            echo "Backup restoration failed!"
                        fi

                    else
                        echo "Unable to create destination directory."
                    fi

                else
                    echo "Destination directory creation failed!"
                fi
            fi
        fi
    fi
}

#---------------------------------------------------------------
# Option 4: Delete backup

deleting_backup(){

    echo "Current available backups are:"
    available_backups

    read -r -p "Enter the backup filename to delete: " delete_backup
    echo ""

    if [[ -z "$delete_backup" ]]; then
        echo "Filename cannot be empty."

    elif [[ "$delete_backup" == */* ]]; then
        echo "Please enter only the backup filename."

    else
        deleting_path="$BACKUP_DIR/$delete_backup"

        if [[ ! -f "$deleting_path" ]]; then
            echo "Backup file does not exist."

        else
            read -r -p "Are you sure you want to delete it? [y/n]: " confirmation
            echo ""

            if [[ "$confirmation" == "y" || "$confirmation" == "Y" ]]; then

                if rm -- "$deleting_path"; then
                    echo "Backup deleted successfully!"
                else
                    echo "Backup deletion failed!"
                fi

            elif [[ "$confirmation" == "n" || "$confirmation" == "N" ]]; then
                echo "Deletion cancelled."

            else
                echo "Invalid confirmation. Please enter y or n."
            fi
        fi
    fi
}

#---------------------------------------------------------------
# Option 5: Return to main menu

return_to_main(){
    echo "Exiting Backup Management."
    exit 0
}

#---------------------------------------------------------------
# Main menu loop

while true
do
    menu
    user_input

    case "$choice" in

        1)
            echo "Creating the compressed backup..."
            compressed_backup
            ;;

        2)
            available_backups
            ;;

        3)
            restoring_backup
            ;;

        4)
            deleting_backup
            ;;

        5)
            return_to_main
            ;;

        *)
            echo "Enter a valid input!"
            ;;
    esac
done


