from fastapi import FastAPI, HTTPException
from pydantic import BaseModel

app = FastAPI()

class Item(BaseModel):
    name: str
    value: int

@app.post("/items/")
async def create_item(item: Item):
    return {"item_name": item.name, "item_value": item.value}
