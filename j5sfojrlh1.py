import pymongo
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
        "source_file": "j5sfojrlh1.py"
    }
    
    # Insert the document
    result = collection.insert_one(document)
    print(f"Document inserted with ID: {result.inserted_id}")
    
    print(f"New document inserted from randomly named file: {random_filename}")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please make sure MongoDB is running.")
except Exception as e:
    print(f"An error occurred: {e}")
