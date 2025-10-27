import psutil
import random
import string
import os

def generate_random_filename(extension=".txt"):
    """Generate a random filename with the given extension"""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return random_string + extension

def get_process_list():
    """Get list of running processes"""
    processes = []
    for proc in psutil.process_iter(['pid', 'name', 'username']):
        try:
            processes.append(proc.info)
        except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
            pass
    return processes

def main():
    # Get the list of processes
    processes = get_process_list()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the process list to the file
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write("Process List:\n")
        f.write("-" * 50 + "\n")
        for process in processes:
            f.write(f"PID: {process['pid']}, Name: {process['name']}, User: {process.get('username', 'N/A')}\n")
    
    print(f"Process list saved to {random_filename}")

if __name__ == "__main__":
    main()