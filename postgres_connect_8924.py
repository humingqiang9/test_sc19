"""
Python script to connect to PostgreSQL using psycopg2
"""
import psycopg2
from psycopg2 import sql
import random
import string

def generate_random_string(length=10):
    """Generate a random string of fixed length"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database
    
    Args:
        host (str): PostgreSQL server host
        database (str): Database name
        user (str): Username
        password (str): Password
        port (int): Port number (default 5432)
    
    Returns:
        connection: psycopg2 connection object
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
        
        print("Successfully connected to PostgreSQL database!")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def main():
    # Example connection parameters (these would need to be updated with actual values)
    # For demonstration purposes only - in a real application, these should be 
    # loaded from environment variables or a secure configuration
    host = "localhost"  # or your PostgreSQL server address
    database = "your_database_name"
    user = "your_username"
    password = "your_password"
    port = 5432  # default PostgreSQL port
    
    print("Attempting to connect to PostgreSQL...")
    connection = connect_to_postgres(host, database, user, password, port)
    
    if connection:
        # Perform database operations here
        # For example, you could execute queries, create tables, etc.
        
        # Close the connection when done
        connection.close()
        print("PostgreSQL connection closed.")
    else:
        print("Failed to establish connection.")

if __name__ == "__main__":
    main()