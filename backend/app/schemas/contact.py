from pydantic import BaseModel, EmailStr
from datetime import datetime
from typing import Optional

class ContactSubmissionBase(BaseModel):
    name: str
    email: EmailStr
    phone: Optional[str] = None
    message: str

class ContactSubmissionCreate(ContactSubmissionBase):
    pass

class ContactSubmission(ContactSubmissionBase):
    id: int
    created_at: datetime

    class Config:
        orm_mode = True
