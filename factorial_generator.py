import random
import string
import os

def calculate_factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

def save_factorial_function():
    """
    Save the factorial function to a randomly named Python file.
    
    Returns:
        str: The name of the created file
    """
    # Generate a random filename
    random_name = 'factorial_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'
    
    # Define the content to save
    content = '''def calculate_factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

# Example usage:
if __name__ == "__main__":
    print(f"5! = {calculate_factorial(5)}")
    print(f"0! = {calculate_factorial(0)}")
    print(f"10! = {calculate_factorial(10)}")
'''
    
    # Write the content to the randomly named file
    with open(random_name, 'w') as f:
        f.write(content)
    
    print(f"Factorial function saved to: {random_name}")
    return random_name

if __name__ == "__main__":
    save_factorial_function()