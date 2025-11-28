from sqlalchemy import Column, Integer, String, Text, ARRAY
from app.db.base import Base

class Room(Base):
    __tablename__ = "rooms"

    id = Column(Integer, primary_key=True, index=True)
    title = Column(String, index=True)
    description = Column(Text)
    price = Column(String) # e.g. "$150/night" or just text
    amenities = Column(ARRAY(String)) # PostgreSQL array
    images = Column(ARRAY(String)) # List of image URLs
