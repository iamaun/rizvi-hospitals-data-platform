-- Databricks SQL: run each SELECT as a separate dashboard dataset.
-- Patient KPI dataset
SELECT COUNT(*) AS total_patients,
       ROUND(AVG(age),1) AS average_age,
       COUNT(DISTINCT insurance_provider_id) AS referenced_insurance_providers
FROM rizvihospitals_tables.gold.patient_360;

-- Patient demographics
SELECT state, gender, COUNT(*) AS patients
FROM rizvihospitals_tables.gold.patient_360
GROUP BY state, gender;

-- Insurance coverage
SELECT insurance_provider_name, COUNT(*) AS patients
FROM rizvihospitals_tables.gold.patient_360
GROUP BY insurance_provider_name;

-- Lab KPI dataset; total tests are additive across hospital/date grain
SELECT SUM(total_tests) AS total_tests,
       SUM(abnormal_test_count) AS abnormal_tests,
       SUM(critical_test_count) AS critical_tests,
       COUNT(DISTINCT hospital_id) AS hospitals_with_lab_activity
FROM rizvihospitals_tables.gold.hospital_daily_summary;

-- Hospital daily time series
SELECT hospital_id,hospital_name,summary_date,total_tests,
       abnormal_test_count,critical_test_count,abnormal_rate_pct,critical_rate_pct
FROM rizvihospitals_tables.gold.hospital_daily_summary
ORDER BY summary_date,hospital_id;

-- Monthly trends; rate delta is in percentage points
SELECT test_name,make_date(year,month,1) AS month_start,
       total_tests,abnormal_rate_pct,critical_rate_pct,
       abnormal_rate_change_pct AS abnormal_rate_change_percentage_points
FROM rizvihospitals_tables.gold.lab_test_trends
ORDER BY test_name,month_start;
