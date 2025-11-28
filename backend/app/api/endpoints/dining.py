from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from typing import List
from app.db.session import SessionLocal
from app.models.dining import DiningItem as DiningItemModel
from app.schemas.dining import DiningItem, DiningItemCreate

router = APIRouter()

def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()

@router.post("/", response_model=DiningItem)
def create_dining_item(item: DiningItemCreate, db: Session = Depends(get_db)):
    db_item = DiningItemModel(**item.dict())
    db.add(db_item)
    db.commit()
    db.refresh(db_item)
    return db_item

@router.get("/", response_model=List[DiningItem])
def read_dining_items(skip: int = 0, limit: int = 100, db: Session = Depends(get_db)):
    items = db.query(DiningItemModel).offset(skip).limit(limit).all()
    return items
