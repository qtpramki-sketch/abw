from pydantic import BaseModel
from typing import Optional

class DiningItemBase(BaseModel):
    name: str
    description: str
    price: str
    category: str
    restaurant: str

class DiningItemCreate(DiningItemBase):
    pass

class DiningItem(DiningItemBase):
    id: int

    class Config:
        orm_mode = True
