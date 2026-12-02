-- All names and records are synthetic; key-based reruns leave existing rows intact.
INSERT INTO public.hospitals VALUES
 (1,'Demo Hospital East','Kolkata','West Bengal','General',100,'2026-01-01','2026-01-01'),
 (2,'Demo Hospital South','Hyderabad','Telangana','General',80,'2026-01-01','2026-01-01')
ON CONFLICT(hospital_id) DO NOTHING;
INSERT INTO public.doctors VALUES
 (101,'Demo','Doctor A','General Medicine',1,'2026-01-01','2026-01-01'),
 (102,'Demo','Doctor B','Pathology',2,'2026-01-01','2026-01-01')
ON CONFLICT(doctor_id) DO NOTHING;
INSERT INTO public.patients VALUES
 (1001,'Synthetic','Patient A','1990-01-15','Female','Kolkata','West Bengal',1,201,'2026-01-01','2026-01-01'),
 (1002,'Synthetic','Patient B','1985-05-20','Male','Kolkata','West Bengal',1,202,'2026-01-01','2026-01-01'),
 (1003,'Synthetic','Patient C','2000-09-10','Female','Hyderabad','Telangana',2,201,'2026-01-01','2026-01-01')
ON CONFLICT(patient_id) DO NOTHING;
