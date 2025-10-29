import pymongo
import random
import string
from datetime import datetime

# Create a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Generate random filename first, outside the MongoDB try block
random_filename = generate_random_filename()

# Create a new Python file with random name containing this script
script_content = '''import pymongo
from datetime import datetime

# Connect to MongoDB
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create/Access database and collection
    db = client["test_database"]
    collection = db["test_collection"]
    
    # Create a sample document to insert
    document = {
        "name": "Jane Smith",
        "age": 25,
        "email": "jane.smith@example.com",
        "timestamp": datetime.utcnow(),
        "source_file": "''' + random_filename + '''"
    }
    
    # Insert the document
    result = collection.insert_one(document)
    print(f"Document inserted with ID: {result.inserted_id}")
    
    print(f"New document inserted from randomly named file: {random_filename}")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please make sure MongoDB is running.")
except Exception as e:
    print(f"An error occurred: {e}")
'''

# Write the script content to the randomly named file before attempting MongoDB connection
with open(random_filename, 'w') as file:
    file.write(script_content)

print(f"Script saved to randomly named file: {random_filename}")

# Connect to MongoDB (assuming local MongoDB instance)
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create/Access database and collection
    db = client["test_database"]
    collection = db["test_collection"]
    
    # Create a sample document to insert
    document = {
        "name": "John Doe",
        "age": 30,
        "email": "john.doe@example.com",
        "timestamp": datetime.utcnow()
    }
    
    # Insert the document
    result = collection.insert_one(document)
    print(f"Document inserted with ID: {result.inserted_id}")
    
    print(f"Document successfully inserted into MongoDB")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please make sure MongoDB is running.")
except Exception as e:
    print(f"An error occurred: {e}")