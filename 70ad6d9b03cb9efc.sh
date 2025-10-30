#!/bin/bash

# Function to check disk usage
check_disk_usage() {
    # Get the disk usage percentage (removing the % sign)
    usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
    
    echo "Current disk usage: ${usage}%"
    
    # Check if usage is greater than 80%
    if [ "$usage" -gt 80 ]; then
        echo "ALERT: Disk usage is ${usage}%, which is over 80%!"
        # You can customize the alert method here (email, log, etc.)
        # For example: echo "$(date): Disk usage is ${usage}%" >> /var/log/disk_alert.log
        return 1
    else
        echo "Disk usage is normal: ${usage}%"
        return 0
    fi
}

# Call the function
check_disk_usage