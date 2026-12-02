# Source-to-target mappings

`sttm_silver_to_gold.xlsx` contains sheets for conventions and the three Gold tables. It was copied from the owner's Databricks repository, rebranded for Rizvi Hospitals and adjusted to the consolidated notebook names. Original tutorial attribution is retained in the repository credits.

| Target | Driving source | Enrichment |
| --- | --- | --- |
| patient_360 | patients | hospitals, insurance_providers and patient-level lab aggregates |
| hospital_daily_summary | lab_results grouped by hospital/date | hospitals and calendar |
| lab_test_trends | lab_results grouped by test/year/month | calendar month attributes |

The executable notebooks are the authority for current calculations. Compare any workbook edits against actual SQL before claiming a mapping is implemented.
