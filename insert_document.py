from pymongo import MongoClient
import random
import string

# Generate a random filename
random_suffix = ''.join(random.choices(string.ascii_lowercase, k=10))
filename = f"mongo_script_{random_suffix}.py"

# Create a Python script that inserts a document
script_content = f'''from pymongo import MongoClient

# Connect to MongoDB (adjust the connection string as needed)
client = MongoClient("mongodb://localhost:27017/")

# Select database and collection
db = client["mydatabase"]
collection = db["mycollection"]

# Document to insert
document = {{
    "name": "John Doe",
    "age": 30,
    "email": "john.doe@example.com",
    "created_at": "2026-01-29"
}}

# Insert the document
result = collection.insert_one(document)
print(f"Document inserted with _id: {{result.inserted_id}}")
'''

# Save the script to a randomly named file
with open(filename, 'w') as f:
    f.write(script_content)

print(f"Script saved to: {filename}")
print("\nScript content:")
print(script_content)
