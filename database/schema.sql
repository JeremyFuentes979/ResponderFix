-- ResponderFix Database Schema
-- Created: 2026-06-25
-- Synced via Turso (team-db)
--
-- Tables:
--   technicians    - EVT profiles (name, location, mobile/shop, bio)
--   certifications - Technician certifications (EVT, ASE, etc.)
--   specialties    - Technician areas of expertise
--   agencies       - Public safety departments (Fire, EMS, Police)
--   reviews        - Agency reviews of technicians

-- Technicians table
CREATE TABLE IF NOT EXISTS technicians (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE,
    phone TEXT,
    location_city TEXT,
    location_state TEXT,
    is_mobile INTEGER DEFAULT 0,
    shop_name TEXT,
    bio TEXT,
    verified INTEGER DEFAULT 0,
    created_at TEXT DEFAULT (datetime('now'))
);

-- Certifications table
CREATE TABLE IF NOT EXISTS certifications (
    id TEXT PRIMARY KEY,
    technician_id TEXT NOT NULL REFERENCES technicians(id),
    certification_name TEXT NOT NULL,
    issuing_body TEXT,
    certification_number TEXT,
    issued_date TEXT,
    expiry_date TEXT,
    verified INTEGER DEFAULT 0
);

-- Specialties table
CREATE TABLE IF NOT EXISTS specialties (
    id TEXT PRIMARY KEY,
    technician_id TEXT NOT NULL REFERENCES technicians(id),
    specialty_name TEXT NOT NULL,
    years_experience INTEGER DEFAULT 0
);

-- Agencies (public safety departments)
CREATE TABLE IF NOT EXISTS agencies (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    type TEXT CHECK(type IN ('Fire','EMS','Police','Combined')),
    location_city TEXT,
    location_state TEXT,
    contact_name TEXT,
    contact_email TEXT UNIQUE,
    contact_phone TEXT,
    created_at TEXT DEFAULT (datetime('now'))
);

-- Reviews from agencies
CREATE TABLE IF NOT EXISTS reviews (
    id TEXT PRIMARY KEY,
    technician_id TEXT NOT NULL REFERENCES technicians(id),
    agency_id TEXT NOT NULL REFERENCES agencies(id),
    rating INTEGER CHECK(rating >= 1 AND rating <= 5),
    review_text TEXT,
    work_description TEXT,
    verified INTEGER DEFAULT 0,
    created_at TEXT DEFAULT (datetime('now'))
);
