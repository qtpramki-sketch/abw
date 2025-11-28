from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

app = FastAPI(title="Ariel Broadway Hotel API")

# Configure CORS
origins = [
    "http://localhost:3000",  # Next.js frontend
    "http://localhost:8000",
]

app.add_middleware(
    CORSMiddleware,
    allow_origins=origins,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

from app.api.endpoints import rooms, events, dining, contact

app.include_router(rooms.router, prefix="/api/rooms", tags=["rooms"])
app.include_router(events.router, prefix="/api/events", tags=["events"])
app.include_router(dining.router, prefix="/api/dining", tags=["dining"])
app.include_router(contact.router, prefix="/api/contact", tags=["contact"])

@app.get("/")
def read_root():
    return {"message": "Welcome to Ariel Broadway Hotel API"}
