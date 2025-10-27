import random
import string
import os

# PyMongo script content
pymongo_code = '''import pymongo
import random
import string
from datetime import datetime

# Connect to MongoDB (assuming MongoDB is running locally on default port 27017)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create a random database name
db_name = "test_db_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
db = client[db_name]

# Create a random collection name
collection_name = "test_collection_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
collection = db[collection_name]

# Create a document to insert with random data
document = {
    "name": "John Doe",
    "age": random.randint(18, 65),
    "email": f"user_{''.join(random.choices(string.ascii_lowercase + string.digits, k=5))}@example.com",
    "timestamp": datetime.now()
}

# Insert the document
result = collection.insert_one(document)

print(f"Document inserted with ID: {result.inserted_id}")
print(f"Database: {db_name}")
print(f"Collection: {collection_name}")
print(f"Inserted document: {document}")

# Close the connection
client.close()
'''

# Generate a random filename
random_filename = "pymongo_insert_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".py"

# Write the code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(pymongo_code)

print(f"PyMongo script saved to: {random_filename}")