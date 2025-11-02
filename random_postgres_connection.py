import psycopg2
from psycopg2 import sql
import random
import string

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Establish the connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f'Successfully connected to PostgreSQL database!')
        print(f'PostgreSQL version: {db_version[0]}')
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f'Error connecting to PostgreSQL database: {e}')
        return False

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

if __name__ == "__main__":
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the content for the new randomly named file
    script_content = '''import psycopg2
from psycopg2 import sql

def connect_to_postgres(host, database, user, password, port=5432):
    \"\"\"
    Connect to PostgreSQL database using psycopg2
    \"\"\"
    try:
        # Establish the connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f'Successfully connected to PostgreSQL database!')
        print(f'PostgreSQL version: {db_version[0]}')
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f'Error connecting to PostgreSQL database: {e}')
        return False

if __name__ == \"__main__\":
    # Example usage - replace these values with your actual database credentials
    HOST = \"localhost\"  # Replace with your PostgreSQL host
    DATABASE = \"your_database_name\"  # Replace with your database name
    USER = \"your_username\"  # Replace with your username
    PASSWORD = \"your_password\"  # Replace with your password
    PORT = 5432  # Default PostgreSQL port
    
    print(\"Attempting to connect to PostgreSQL...\")
    
    # Connect to the database
    success = connect_to_postgres(HOST, DATABASE, USER, PASSWORD, PORT)
    
    if success:
        print(\"Connection successful!\")
    else:
        print(\"Connection failed!\")
'''
    
    # Write the content to the randomly named file
    with open(f'/workspace/{random_filename}', 'w') as f:
        f.write(script_content)
    
    print(f'Created PostgreSQL connection script: {random_filename}')
    
    # Example usage - replace these values with your actual database credentials
    HOST = "localhost"  # Replace with your PostgreSQL host
    DATABASE = "your_database_name"  # Replace with your database name
    USER = "your_username"  # Replace with your username
    PASSWORD = "your_password"  # Replace with your password
    PORT = 5432  # Default PostgreSQL port
    
    print("Attempting to connect to PostgreSQL...")
    
    # Connect to the database
    success = connect_to_postgres(HOST, DATABASE, USER, PASSWORD, PORT)
    
    if success:
        print("Connection successful!")
    else:
        print("Connection failed!")