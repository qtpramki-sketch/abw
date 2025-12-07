-- PostgreSQL Database Setup Script
-- Run this script to create the database for Ariel Broadway Hotel

-- Create database
CREATE DATABASE ariel_broadway_hotel;

-- Connect to the database
\c ariel_broadway_hotel;

-- Grant privileges (if needed)
-- GRANT ALL PRIVILEGES ON DATABASE ariel_broadway_hotel TO postgres;

-- Verify connection
SELECT current_database();
