import configparser
import random
import string
import os

def generate_random_filename(extension=".ini"):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"config_{random_string}{extension}"

def create_database_ini():
    """Create an INI file with database settings."""
    # Create a ConfigParser object
    config = configparser.ConfigParser()
    
    # Add database section with various settings
    config['database'] = {
        'host': 'localhost',
        'port': '5432',
        'name': 'myapp_db',
        'username': 'db_user',
        'password': 'secure_password',
        'timeout': '30',
        'ssl_mode': 'require'
    }
    
    # Add another section for connection pooling
    config['pool'] = {
        'min_connections': '5',
        'max_connections': '20',
        'connection_timeout': '60'
    }
    
    # Generate a random filename
    filename = generate_random_filename('.ini')
    
    # Write the configuration to the file
    with open(filename, 'w') as configfile:
        config.write(configfile)
    
    print(f"INI file created: {filename}")
    return filename

if __name__ == "__main__":
    created_file = create_database_ini()
    print(f"Database configuration saved to: {created_file}")