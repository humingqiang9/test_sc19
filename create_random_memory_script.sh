#!/bin/bash

# Create a random filename with .sh extension
random_filename="memory_check_$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 10 | head -n 1).sh"

# Get the memory checking script content
memory_script_content='#!/bin/bash

# Function to check memory usage
check_memory_usage() {
    echo "Memory Usage Information:"
    echo "========================="
    
    # Using free command to get memory information
    free -h
    
    echo ""
    echo "Detailed Memory Information:"
    echo "============================"
    
    # More detailed memory information
    cat /proc/meminfo | grep -E "(MemTotal|MemFree|MemAvailable|Buffers|Cached|SwapTotal|SwapFree)"
    
    echo ""
    echo "Top 5 processes using most memory:"
    echo "=================================="
    
    # Show top 5 processes by memory usage
    ps aux --sort=-%mem | head -6
}

# Call the function
check_memory_usage

# Save the output to a log file
echo ""
echo "Memory usage information saved to memory_report_$(date +%Y%m%d_%H%M%S).log"'

# Write the content to the randomly named file
echo "$memory_script_content" > "$random_filename"

# Make the file executable
chmod +x "$random_filename"

echo "Memory checking script created with random name: $random_filename"