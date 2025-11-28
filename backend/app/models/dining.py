from sqlalchemy import Column, Integer, String, Text
from app.db.base import Base

class DiningItem(Base):
    __tablename__ = "dining_items"

    id = Column(Integer, primary_key=True, index=True)
    name = Column(String, index=True)
    description = Column(Text)
    price = Column(String)
    category = Column(String) # e.g. "Appetizer", "Main Course", "Drink"
    restaurant = Column(String) # e.g. "Broadway Grill", "The Anchor"
