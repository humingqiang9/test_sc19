import mysql.connector
from mysql.connector import Error
import os
from dotenv import load_dotenv

# Load environment variables from .env file if present
load_dotenv()

def execute_select_query():
    """
    Executes a SELECT query on MySQL database
    """
    connection = None
    try:
        # Database connection parameters
        # You can either set these as environment variables or update the values directly
        config = {
            'host': os.getenv('DB_HOST', 'localhost'),
            'database': os.getenv('DB_NAME', 'your_database'),
            'user': os.getenv('DB_USER', 'your_username'),
            'password': os.getenv('DB_PASSWORD', 'your_password'),
            'port': int(os.getenv('DB_PORT', 3306))
        }
        
        # Establish connection
        connection = mysql.connector.connect(**config)
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Example SELECT query - you can modify this as needed
            select_query = "SELECT * FROM your_table_name LIMIT 10;"
            
            # Execute the query
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print(f"Column names: {column_names}")
            
            # Print the records
            print(f"Total number of rows: {cursor.rowcount}")
            print("Records:")
            for row in records:
                print(row)
                
            return records
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return None
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

def execute_custom_select_query(query, params=None):
    """
    Executes a custom SELECT query on MySQL database
    
    Args:
        query (str): The SELECT query to execute
        params (tuple): Optional parameters for the query
    
    Returns:
        list: The result of the query
    """
    connection = None
    try:
        # Database connection parameters
        config = {
            'host': os.getenv('DB_HOST', 'localhost'),
            'database': os.getenv('DB_NAME', 'your_database'),
            'user': os.getenv('DB_USER', 'your_username'),
            'password': os.getenv('DB_PASSWORD', 'your_password'),
            'port': int(os.getenv('DB_PORT', 3306))
        }
        
        # Establish connection
        connection = mysql.connector.connect(**config)
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Execute the query with parameters if provided
            if params:
                cursor.execute(query, params)
            else:
                cursor.execute(query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print(f"Column names: {column_names}")
            
            # Print the records
            print(f"Total number of rows: {cursor.rowcount}")
            print("Records:")
            for row in records:
                print(row)
                
            return records
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return None
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    print("Executing default SELECT query...")
    execute_select_query()
    
    print("\n" + "="*50 + "\n")
    
    # Example of executing a custom SELECT query
    # Uncomment and modify the following lines to test custom queries:
    # custom_query = "SELECT * FROM users WHERE age > %s;"
    # execute_custom_select_query(custom_query, (18,))