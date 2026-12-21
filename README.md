# Linux System Administration Toolkit

A Bash-based Linux administration toolkit designed to simplify, automate, and monitor common system administration tasks.

## Overview

The **Linux System Administration Toolkit** is a command-line application developed to reduce repetitive manual work performed by Linux system administrators.

In an organizational environment, Linux administrators regularly perform tasks such as managing users and groups, assigning file permissions, maintaining backups, monitoring server health, and managing system services.

Performing these operations manually and repeatedly can consume time and increase the possibility of human error.

This project aims to bring selected administrative operations together into a single, modular toolkit that helps administrators configure, monitor, and automate routine Linux administration tasks.

## Project Objectives

In an organizational environment, Linux system administrators are responsible for maintaining and managing various aspects of Linux servers.

The primary objectives of this project are:

1. **File and Directory Management**
   - Organize and maintain organizational files and directories.
   - Perform selected file and directory operations.

2. **User and Group Management**
   - Create and manage Linux user accounts.
   - Create and manage groups.
   - Assign users to appropriate groups based on their responsibilities.

3. **Permission Management**
   - Manage file and directory permissions.
   - Configure ownership and group ownership.
   - Control access to organizational resources.

4. **Backup Management and Automation**
   - Create compressed backups of important files and directories.
   - Automate backup operations.
   - Implement backup retention policies to manage older backup files.
   - Support backup listing and restoration.

5. **System Health Monitoring**
   - Monitor CPU and memory utilization.
   - Check disk space and filesystem usage.
   - Inspect running processes and system information.

6. **System Service Management**
   - Check the status of Linux services.
   - Start, stop, and restart selected services.
   - Inspect service-related information.

These operations represent common administrative responsibilities that are performed regularly in Linux-based organizational environments.

## Technology Stack and Environment

| Technology | Purpose |
|---|---|
| Linux Kernel | Core operating-system component |
| CentOS Stream | Linux distribution used for development and testing |
| Bash Shell Scripting | Implementation of administrative automation |
| Oracle VirtualBox | Virtualization platform for the Linux lab |
| SSH | Secure remote administration |
| Cron / systemd Timers | Scheduling automated administrative tasks |
| Git | Version control |
| GitHub | Source code hosting and project management |

## Project Architecture

The toolkit follows a modular architecture in which each administrative function is separated into an individual module.

The main application acts as the entry point and provides a central menu through which users can access the different administrative modules.

Each module is responsible for its respective operations, while shared configuration and logging resources support the overall application.
<img width="1344" height="756" alt="image" src="https://github.com/user-attachments/assets/f0428d28-fb98-45e9-9869-fe1ac4377327" />

## Project Status

**Current Stage:** Initial Development-First Module is Implemented.

The project is being developed incrementally, Done with the application structure and main menu,  and implemented the User-Management Module .Starting with the second module followed by the implementation and testing of individual administrative modules.

## Future Enhancements

Additional functionality, improvements, and documentation will be added as the project progresses.

