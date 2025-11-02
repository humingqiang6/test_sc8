import random
import string
import os

def generate_random_filename():
    """Generate a random Python filename."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_pymongo_script():
    """Create the PyMongo script content."""
    script_content = '''import pymongo
import random
import string

# Create a connection to MongoDB
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create or connect to a database
db = client["sample_db"]

# Create or connect to a collection
collection = db["sample_collection"]

# Create a sample document to insert
document = {
    "name": "John Doe",
    "age": 30,
    "email": "john.doe@example.com",
    "city": "New York",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=10))
}

# Insert the document into the collection
result = collection.insert_one(document)

print(f"Document inserted with ID: {result.inserted_id}")

# Verify the document was inserted
retrieved_doc = collection.find_one({"_id": result.inserted_id})
print(f"Retrieved document: {retrieved_doc}")

# Close the connection
client.close()
'''
    return script_content

# Generate a random filename
filename = generate_random_filename()

# Create the PyMongo script content
script_content = create_pymongo_script()

# Write the script to the randomly named file
with open(filename, 'w') as file:
    file.write(script_content)

print(f"PyMongo script saved to: {filename}")