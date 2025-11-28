from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from typing import List
from app.db.session import SessionLocal
from app.models.contact import ContactSubmission as ContactModel
from app.schemas.contact import ContactSubmission, ContactSubmissionCreate

router = APIRouter()

def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()

@router.post("/", response_model=ContactSubmission)
def create_contact_submission(submission: ContactSubmissionCreate, db: Session = Depends(get_db)):
    db_submission = ContactModel(**submission.dict())
    db.add(db_submission)
    db.commit()
    db.refresh(db_submission)
    return db_submission

@router.get("/", response_model=List[ContactSubmission])
def read_contact_submissions(skip: int = 0, limit: int = 100, db: Session = Depends(get_db)):
    submissions = db.query(ContactModel).offset(skip).limit(limit).all()
    return submissions
