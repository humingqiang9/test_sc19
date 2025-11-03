#!/usr/bin/env python3
"""
PostgreSQL Connection Script using psycopg2
This script demonstrates how to connect to a PostgreSQL database using psycopg2.
"""

import psycopg2
from psycopg2 import sql
import sys


def connect_to_postgresql(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database
    
    Args:
        host (str): Database host
        database (str): Database name
        user (str): Database user
        password (str): Database password
        port (int): Database port (default 5432)
    
    Returns:
        connection: psycopg2 connection object
    """
    try:
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        return connection
    
    except psycopg2.Error as error:
        print(f"Error connecting to PostgreSQL: {error}")
        sys.exit(1)


def execute_query(connection, query):
    """
    Execute a SQL query
    
    Args:
        connection: psycopg2 connection object
        query (str): SQL query to execute
    
    Returns:
        list: Query results
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        # If it's a SELECT query, fetch results
        if query.strip().upper().startswith('SELECT'):
            results = cursor.fetchall()
            return results
        else:
            # For other queries like INSERT, UPDATE, DELETE
            connection.commit()
            print("Query executed successfully!")
            return None
    
    except psycopg2.Error as error:
        print(f"Error executing query: {error}")
        connection.rollback()
        return None
    
    finally:
        if cursor:
            cursor.close()


def main():
    """
    Main function to demonstrate PostgreSQL connection
    """
    # Database connection parameters
    # Note: In a real application, these should be loaded from environment variables or config
    db_config = {
        'host': 'localhost',      # Replace with your host
        'database': 'your_db',    # Replace with your database name
        'user': 'your_user',      # Replace with your username
        'password': 'your_password',  # Replace with your password
        'port': 5432              # Default PostgreSQL port
    }
    
    # Connect to PostgreSQL
    conn = connect_to_postgresql(**db_config)
    
    try:
        # Example: Execute a simple query
        results = execute_query(conn, "SELECT version();")
        if results:
            print("PostgreSQL version:", results[0][0])
        
        # Example: List all tables
        results = execute_query(conn, "SELECT table_name FROM information_schema.tables WHERE table_schema = 'public';")
        if results:
            print("Tables in database:")
            for table in results:
                print(f"  - {table[0]}")
    
    except Exception as e:
        print(f"An error occurred: {e}")
    
    finally:
        # Close the connection
        if conn:
            conn.close()
            print("PostgreSQL connection closed.")


if __name__ == "__main__":
    main()