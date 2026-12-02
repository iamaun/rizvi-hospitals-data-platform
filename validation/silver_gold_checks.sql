-- Databricks SQL: each SELECT is a separate check.
SELECT 'hospitals' AS table_name,COUNT(*) AS rows FROM rizvihospitals_tables.silver.hospitals
UNION ALL SELECT 'doctors',COUNT(*) FROM rizvihospitals_tables.silver.doctors
UNION ALL SELECT 'patients',COUNT(*) FROM rizvihospitals_tables.silver.patients
UNION ALL SELECT 'insurance_providers',COUNT(*) FROM rizvihospitals_tables.silver.insurance_providers
UNION ALL SELECT 'lab_results',COUNT(*) FROM rizvihospitals_tables.silver.lab_results;

-- Required and unique patient keys: expect zero rows.
SELECT patient_id,COUNT(*) AS rows FROM rizvihospitals_tables.silver.patients
GROUP BY patient_id HAVING patient_id IS NULL OR COUNT(*)>1;

-- Gold grain checks: expect zero rows.
SELECT patient_id,COUNT(*) AS rows FROM rizvihospitals_tables.gold.patient_360
GROUP BY patient_id HAVING COUNT(*)>1;
SELECT hospital_id,summary_date,COUNT(*) AS rows
FROM rizvihospitals_tables.gold.hospital_daily_summary
GROUP BY hospital_id,summary_date HAVING COUNT(*)>1;
SELECT test_name,year,month,COUNT(*) AS rows
FROM rizvihospitals_tables.gold.lab_test_trends
GROUP BY test_name,year,month HAVING COUNT(*)>1;

-- Referential integrity: expect zero rows.
SELECT l.patient_id FROM rizvihospitals_tables.silver.lab_results l
LEFT ANTI JOIN rizvihospitals_tables.silver.patients p ON l.patient_id=p.patient_id;
SELECT p.registered_hospital_id FROM rizvihospitals_tables.silver.patients p
LEFT ANTI JOIN rizvihospitals_tables.silver.hospitals h ON p.registered_hospital_id=h.hospital_id;
SELECT p.insurance_provider_id FROM rizvihospitals_tables.silver.patients p
LEFT ANTI JOIN rizvihospitals_tables.silver.insurance_providers i ON p.insurance_provider_id=i.insurance_provider_id;

-- Reconcile aggregate test totals.
SELECT (SELECT COUNT(*) FROM rizvihospitals_tables.silver.lab_results) AS silver_tests,
       (SELECT SUM(total_tests) FROM rizvihospitals_tables.gold.hospital_daily_summary) AS daily_tests,
       (SELECT SUM(total_tests) FROM rizvihospitals_tables.gold.lab_test_trends) AS monthly_tests;

-- Rate range check: expect zero rows.
SELECT * FROM rizvihospitals_tables.gold.lab_test_trends
WHERE abnormal_rate_pct NOT BETWEEN 0 AND 100 OR critical_rate_pct NOT BETWEEN 0 AND 100;
