from pydantic import BaseModel
from typing import List, Optional

class RoomBase(BaseModel):
    title: str
    description: str
    price: Optional[str] = None
    amenities: List[str] = []
    images: List[str] = []

class RoomCreate(RoomBase):
    pass

class Room(RoomBase):
    id: int

    class Config:
        orm_mode = True
