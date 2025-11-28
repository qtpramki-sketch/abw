from sqlalchemy import Column, Integer, String, Text, DateTime, ARRAY
from app.db.base import Base

class Event(Base):
    __tablename__ = "events"

    id = Column(Integer, primary_key=True, index=True)
    title = Column(String, index=True)
    description = Column(Text)
    date = Column(DateTime, nullable=True)
    image_url = Column(String)
    category = Column(String) # e.g. "Wedding", "Meeting", "Special Event"
