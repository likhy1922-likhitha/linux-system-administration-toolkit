
# Linux System Administration Toolkit

A Bash-based Linux administration toolkit designed to simplify and automate common Linux system administration tasks.

## Overview

The **Linux System Administration Toolkit** is a command-line application developed to reduce repetitive manual work performed by Linux system administrators.

Linux administrators regularly perform tasks such as managing users, configuring file permissions, maintaining backups, monitoring system resources, and managing system services.

Performing these operations manually can consume time and increase the possibility of human error.

This project brings selected administrative operations together into a single, modular toolkit that helps administrators perform routine tasks through a centralized command-line interface.

## Project Objectives

The primary objectives of this project are:

1. **User Management**
   - Create and manage Linux user accounts.
   - View user information.
   - Lock and unlock user accounts.
   - Manage user passwords.

2. **Permission Management**
   - View file and directory permissions.
   - Modify file and directory permissions.
   - Change file ownership and group ownership.

3. **Backup Management**
   - Create compressed backups of files and directories.
   - List available backups.
   - Restore backups to specified destinations.
   - Delete unwanted backup files.

4. **System Information**
   - Display operating system information.
   - Retrieve hostname and kernel information.
   - Display CPU and memory information.
   - Inspect disk and filesystem usage.
   - Check system uptime.

5. **System Health Monitoring**
   - Monitor system load information.
   - Check memory utilization.
   - Check disk space and filesystem usage.
   - Identify resource-consuming processes.
   - Display system uptime and health information.

6. **Service Management**
   - List running Linux services.
   - Check individual service status.
   - Start, stop, and restart services.
   - Enable and disable services at system boot.

## Technology Stack and Environment

| Technology | Purpose |
|---|---|
| CentOS Stream 10 | Linux development and testing environment |
| Bash Shell Scripting | Implementation of administration tasks |
| Linux Commands and Utilities | System information and administration |
| systemd / systemctl | Linux service management |
| Oracle VirtualBox | Virtualization platform |
| SSH | Secure remote administration |
| Git | Version control |
| GitHub | Source code hosting |

## Project Architecture

The toolkit follows a modular architecture in which each administrative function is separated into an individual module.

The main application acts as the entry point and provides a central menu through which users can access the different administrative modules.

Each module is responsible for its respective operations, making the toolkit easier to maintain, test, and extend.

![Linux System Administration Toolkit Architecture](https://github.com/user-attachments/assets/e2c87f08-9ee8-4c69-b84f-77c8f7885989)

## Project Structure

```text
linux-system-administration-toolkit/
│
├── scripts/
│   ├── main.sh
│   │
│   ├── users/
│   │   └── user_management.sh
│   │
│   ├── permissions/
│   │   └── permission_management.sh
│   │
│   ├── backup/
│   │   └── backup_management.sh
│   │
│   ├── system/
│   │   └── system_info.sh
│   │
│   ├── monitoring/
│   │   └── health_check.sh
│   │
│   └── services/
│       └── service_management.sh
│
├── backups/
│
├── README.md
└── .gitignore
```

## Implemented Modules

The following six modules have been developed:

| Module | Implementation |
|---|---|
| User Management | Implemented |
| Permission Management | Implemented |
| Backup Management | Implemented |
| System Information | Implemented |
| System Health Monitoring | Implemented |
| Service Management | Implemented |

## Installation and Execution

### Prerequisites

- A Linux environment (CentOS Stream recommended).
- Bash shell.
- Git installed on the system.
- Appropriate administrative privileges for privileged operations.

### Clone the Repository

```bash
git clone https://github.com/likhy1922-likhitha/linux-system-administration-toolkit.git
```

### Navigate to the Project Directory

```bash
cd linux-system-administration-toolkit
```

### Run the Toolkit

```bash
bash scripts/main.sh
```

The main menu provides access to all six administrative modules.

Some operations, such as managing users, changing ownership, and controlling system services, require appropriate administrative privileges.

## Future Enhancements

The following improvements are planned:

- Scheduled backup automation using Cron or systemd timers.
- Backup retention and automatic cleanup policies.
- Improved error handling and logging.
- Additional validation and testing.
- Enhanced reporting and monitoring features.

## Learning Outcomes

Through this project, I have gained practical experience in:

- Linux system administration.
- Bash scripting and automation.
- User and permission management.
- Backup and restoration operations.
- Linux system monitoring.
- Linux service management using systemctl.
- Git and GitHub version control.

---

**Project Status:** Active Development

**Author:** Likhitha Sanaboina

**GitHub Repository:** [Linux System Administration Toolkit](https://github.com/likhy1922-likhitha/linux-system-administration-toolkit)

