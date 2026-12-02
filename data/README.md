# Synthetic demo data

Every record here is invented for reproducibility. These small files do not represent actual patients or the size of a previous cloud run.

| File | Rows | Destination |
| --- | --- | --- |
| hospitals.csv | 2 | PostgreSQL public.hospitals; SQL seeds contain the same fixture |
| doctors.csv | 2 | PostgreSQL public.doctors |
| patients.csv | 3 | PostgreSQL public.patients |
| insurance_providers.csv | 2 | ADLS source/insurance_providers/ |
| lab_results.csv | 4 | ADLS source/lab_results/ |

Use the SQL seeds for the PostgreSQL setup. Upload the two partner files to ADLS before the first master run. Keep future incremental test batches outside the initial source directory until the scenario calls for them.

## Dictionary

- IDs link records across entities; `patient_id` drives patient MERGE.
- `patients.updated_at` is the relational extraction watermark.
- `lab_results.test_date` drives daily/monthly reporting; `result_status` uses Normal, Abnormal or Critical.
- `lab_results.reported_at` describes the source event; the current file ingestion filter uses blob modification time instead.
- `registered_hospital_id` links patients to their hospital; lab records carry their own `hospital_id`.
- Dates are ISO strings in CSV. The existing notebook infers CSV types; validate inferred schema in the target workspace.
