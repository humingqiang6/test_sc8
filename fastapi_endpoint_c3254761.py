from fastapi import FastAPI
import uvicorn

app = FastAPI()

@app.post("/")
async def handle_post(data: dict):
    return {"message": "POST request received", "received_data": data}

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)
