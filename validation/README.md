# Validation scenarios

The repository includes executable query references and a local structural checker. Cloud scenarios below have **not** been executed during portfolio assembly. Save actual run IDs, outputs and screenshots before marking them passed.

| Scenario | Procedure | Acceptance |
| --- | --- | --- |
| Initial full run | Seed the fresh demo and run PL_MASTER | All intended audit rows succeed; Silver and Gold counts match fixture expectations |
| Patient MERGE | Update patient 1001's city and set updated_at to current UTC after the previous watermark; run again | Existing patient changes; patient count stays 3; insertion timestamp is preserved |
| New patient | Insert a synthetic new patient with updated_at beyond the watermark | New key inserted once; expected count increases by one |
| New CSV batch | Upload one new unique lab record as a new file after the last run | Silver lab count increases by one; matching Gold metrics change |
| No new data | Run without source changes or new files | No spurious new lab rows; inspect first-create and missing-path behavior |
| Controlled failure | Use a nonexistent source table only in an isolated test configuration | Failure audit is visible and email identifies the issue; do not advance the failed table watermark |
| Replay | Repeat a previously processed batch | Document current duplicate behavior; do not assume append is idempotent |
| Duplicate patient update | Supply two versions of one key in an existing-target batch | Current dropDuplicates selection is unspecified; record limitation or implement deterministic resolution |

Use `silver_gold_checks.sql` in Databricks and `audit_checks.sql` in Azure SQL. Grain/key checks should return no violating rows. Count reconciliation applies only when no test changes or duplicate batches have been added.

## Fresh fixture expectations

- Silver: hospitals 2, doctors 2, patients 3, insurance_providers 2, lab_results 4.
- Gold: patient_360 3, hospital_daily_summary 4, lab_test_trends 2.
- Total tests reconciled from Silver to both aggregate Gold tables: 4.

The checker `python scripts/validate_repository.py` runs locally without Azure. Its success establishes file structure and reference consistency only.
