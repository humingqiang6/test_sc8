from fastapi import FastAPI
import uuid

app = FastAPI()

@app.post("/data")
async def receive_post_data(item: dict):
    """
    Accepts a POST request with JSON data
    """
    # Generate a random filename
    random_filename = f"received_data_{uuid.uuid4().hex}.json"
    
    # Here you could save the received data to the randomly named file
    # For example, using json.dump to save the data to the file
    import json
    with open(random_filename, 'w') as f:
        json.dump(item, f)
    
    return {
        "message": "Data received successfully",
        "random_filename": random_filename,
        "received_data": item
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)