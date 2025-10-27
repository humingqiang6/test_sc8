import mysql.connector
import random
import string

def execute_select_query():
    """
    Connects to MySQL database and executes a SELECT query
    """
    try:
        # Database connection parameters - you'll need to update these
        config = {
            'user': 'your_username',
            'password': 'your_password',
            'host': 'localhost',  # or your MySQL server address
            'database': 'your_database',
            'raise_on_warnings': True
        }
        
        # Establish connection
        connection = mysql.connector.connect(**config)
        
        # Create cursor
        cursor = connection.cursor()
        
        # Example SELECT query - modify as needed
        select_query = "SELECT * FROM your_table LIMIT 10;"
        cursor.execute(select_query)
        
        # Fetch results
        records = cursor.fetchall()
        
        # Print results
        print(f"Number of records: {cursor.rowcount}")
        for row in records:
            print(row)
            
    except mysql.connector.Error as err:
        print(f"Error: {err}")
        
    finally:
        # Close connections
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection closed.")

if __name__ == "__main__":
    execute_select_query()