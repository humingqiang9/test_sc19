#!/bin/bash

# Demo script to simulate PowerShell script functionality
# Generates a random filename and saves process list to it

random_name="processes_$(shuf -i 1-99999 -n 1).txt"
output_file="/workspace/$random_name"

# Get list of processes and save to file
ps aux > "$output_file"

echo "Process list saved to: $output_file"