import sys
import os

# Add the backend directory to sys.path so we can import from app
# This allows Vercel to find the 'app' module located in '../backend/app'
sys.path.append(os.path.join(os.path.dirname(__file__), '../backend'))

from app.main import app
