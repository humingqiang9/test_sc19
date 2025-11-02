import sqlite3
import random
import string

def create_random_table_name():
    """Generate a random table name"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10))

def create_sqlite_table():
    # Connect to SQLite database (or create it if it doesn't exist)
    conn = sqlite3.connect('example.db')
    
    # Create a cursor object
    cursor = conn.cursor()
    
    # Generate a random table name
    table_name = create_random_table_name()
    
    # Create a table with some example columns
    create_table_query = f'''
    CREATE TABLE IF NOT EXISTS {table_name} (
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL,
        age INTEGER,
        email TEXT UNIQUE,
        created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    )
    '''
    
    cursor.execute(create_table_query)
    
    # Insert some sample data
    sample_data = [
        ('Alice Johnson', 30, 'alice@example.com'),
        ('Bob Smith', 25, 'bob@example.com'),
        ('Charlie Brown', 35, 'charlie@example.com')
    ]
    
    insert_query = f'INSERT INTO {table_name} (name, age, email) VALUES (?, ?, ?)'
    
    cursor.executemany(insert_query, sample_data)
    
    # Commit the changes and close the connection
    conn.commit()
    
    print(f"Table '{table_name}' created successfully with {cursor.rowcount + 3} records inserted.")
    
    # Display the data
    cursor.execute(f'SELECT * FROM {table_name}')
    rows = cursor.fetchall()
    
    print("\nData in the table:")
    for row in rows:
        print(row)
    
    conn.close()

if __name__ == "__main__":
    create_sqlite_table()