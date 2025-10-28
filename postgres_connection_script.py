import psycopg2
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_postgres_connection_file():
    """Create a Python file with PostgreSQL connection code"""
    # Generate random filename
    random_filename = generate_random_filename()
    
    # PostgreSQL connection code
    postgres_code = '''import psycopg2

def connect_to_postgres():
    """
    Function to connect to PostgreSQL database using psycopg2
    """
    try:
        # Connection parameters - these would need to be updated with actual values
        connection = psycopg2.connect(
            host="localhost",          # Replace with your host
            database="your_database",  # Replace with your database name
            user="your_username",      # Replace with your username
            password="your_password",  # Replace with your password
            port="5432"               # Default PostgreSQL port
        )
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print("Connected to PostgreSQL database")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False

if __name__ == "__main__":
    # Connect to the database
    success = connect_to_postgres()
    
    if success:
        print("Successfully connected to PostgreSQL!")
    else:
        print("Failed to connect to PostgreSQL.")
'''
    
    # Write the code to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(postgres_code)
    
    print(f"PostgreSQL connection script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_postgres_connection_file()