-- PostgreSQL: synthetic reference source, not an export of the owner's live schema.
CREATE TABLE IF NOT EXISTS public.hospitals (
 hospital_id INTEGER PRIMARY KEY, hospital_name TEXT NOT NULL,
 city TEXT, state TEXT, hospital_type TEXT, bed_count INTEGER,
 created_at TIMESTAMP NOT NULL, updated_at TIMESTAMP NOT NULL
);
CREATE TABLE IF NOT EXISTS public.doctors (
 doctor_id INTEGER PRIMARY KEY, first_name TEXT, last_name TEXT,
 specialization TEXT, hospital_id INTEGER REFERENCES public.hospitals(hospital_id),
 created_at TIMESTAMP NOT NULL, updated_at TIMESTAMP NOT NULL
);
CREATE TABLE IF NOT EXISTS public.patients (
 patient_id INTEGER PRIMARY KEY, first_name TEXT, last_name TEXT,
 date_of_birth DATE, gender TEXT, city TEXT, state TEXT,
 registered_hospital_id INTEGER REFERENCES public.hospitals(hospital_id),
 insurance_provider_id INTEGER, created_at TIMESTAMP NOT NULL, updated_at TIMESTAMP NOT NULL
);
