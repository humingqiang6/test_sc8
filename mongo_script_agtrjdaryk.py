from pymongo import MongoClient

# Connect to MongoDB (adjust the connection string as needed)
client = MongoClient("mongodb://localhost:27017/")

# Select database and collection
db = client["mydatabase"]
collection = db["mycollection"]

# Document to insert
document = {
    "name": "John Doe",
    "age": 30,
    "email": "john.doe@example.com",
    "created_at": "2026-01-29"
}

# Insert the document
result = collection.insert_one(document)
print(f"Document inserted with _id: {result.inserted_id}")
