# Data model and reporting grain

| Entity | Key | Important relationships |
| --- | --- | --- |
| hospitals | hospital_id | Referenced by doctors, patients and lab_results |
| doctors | doctor_id | hospital_id |
| patients | patient_id | registered_hospital_id, insurance_provider_id |
| insurance_providers | insurance_provider_id | Referenced by patients |
| lab_results | lab_result_id in reference fixture | patient_id, doctor_id, hospital_id |

`patient_360` starts from patients and joins hospitals, insurers and lab counts aggregated by patient. `hospital_daily_summary` groups lab records by hospital and test date. `lab_test_trends` groups lab records by test name, year and month.

The calendar is a supporting date dimension. These reporting tables are curated aggregates and a wide patient view, not a claim that the whole warehouse implements a complete star schema.

LAG compares consecutive observed rows. Missing dates or months mean that a prior row is not necessarily the immediately preceding calendar period. The lab abnormal-rate difference is in percentage points despite the existing column name `abnormal_rate_change_pct`.

Hospital/insurer keys must be unique for joins to preserve intended grain. The included validation queries detect duplicate output grains and missing reference keys. Age is calculated approximately using days / 365.25 in the existing notebook; it is not a clinical age calculation.
