#!/bin/bash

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
echo "Memory usage information saved to memory_report_$(date +%Y%m%d_%H%M%S).log"
