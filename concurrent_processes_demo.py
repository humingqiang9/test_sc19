#!/usr/bin/env python3
"""
Python implementation demonstrating concurrency with processes
Similar to Elixir's process model, this implementation uses Python's multiprocessing
"""

import multiprocessing
import time
import random
import os
from datetime import datetime


def worker_task(n):
    """Simulates work done by a process, similar to Elixir processes"""
    # Simulate some work with random sleep time
    sleep_time = random.uniform(0.5, 2.0)
    time.sleep(sleep_time)
    
    result = n * n
    print(f"Process {n} calculated: {n} * {n} = {result}")
    return (n, result)


def generate_random_filename():
    """Generate a random filename with timestamp"""
    timestamp = int(datetime.now().timestamp())
    random_part = random.randint(100000, 999999)
    return f"concurrent_demo_{timestamp}_{random_part}.txt"


def main():
    print("Starting concurrent processes demo...")
    
    # Create a list of tasks (similar to Elixir's process spawning)
    tasks = list(range(1, 6))  # Tasks for numbers 1 to 5
    
    # Use multiprocessing to execute tasks concurrently
    with multiprocessing.Pool(processes=5) as pool:
        results = pool.map(worker_task, tasks)
    
    # Format the results
    formatted_results = "\n".join([
        f"Process {n}: {n} * {n} = {result}" 
        for n, result in results
    ])
    
    output = f"""Python Concurrency Demo Results
===============================
{formatted_results}

Total processes executed: {len(results)}
Timestamp: {datetime.now()}
"""
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write results to the file
    with open(random_filename, 'w') as f:
        f.write(output)
    
    print(f"\nResults saved to: {random_filename}")
    print(output)
    
    # Verify the file was created
    if os.path.exists(random_filename):
        print(f"File {random_filename} successfully created with size: {os.path.getsize(random_filename)} bytes")


if __name__ == "__main__":
    main()