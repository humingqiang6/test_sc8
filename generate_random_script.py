import random
import string
import os

# PyMongo script content
pymongo_code = '''import pymongo
import random
import string

# Create a connection to MongoDB
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create or access a database
db = client["sample_db"]

# Create or access a collection
collection = db["sample_collection"]

# Generate a random document to insert
random_data = {
    "name": "Sample Document",
    "value": random.randint(1, 100),
    "description": "This is a randomly generated document",
    "timestamp": "2025-01-01",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=10))
}

# Insert the document into the collection
result = collection.insert_one(random_data)

print(f"Document inserted with ID: {result.inserted_id}")

# Verify the document was inserted by finding it
document = collection.find_one({"_id": result.inserted_id})
print(f"Inserted document: {document}")

# Close the connection
client.close()
'''

# Generate a random filename
random_filename = "pymongo_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".py"

# Write the code to the randomly named file
with open(random_filename, 'w') as file:
    file.write(pymongo_code)

print(f"PyMongo script saved to: {random_filename}")