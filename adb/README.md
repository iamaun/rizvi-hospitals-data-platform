# Databricks notebooks

All notebooks live directly in this single `adb/` folder. Import them into the Databricks workspace at `/Shared/rizvi-hospitals-data-platform/adb` using the filename stem as the workspace notebook name; ADF paths omit `.ipynb`.

| Notebook | Inputs | Output / behavior |
| --- | --- | --- |
| `prepare_calendar.ipynb` | No widgets | Creates `rizvihospitals_tables.silver.calender`, 1940-01-01 to 2030-12-31 |
| `landing_to_bronze.ipynb` | source_system, table_name, landing_timestamp, source_file_format | Reads CSV/Parquet from a governed volume, adds lineage and appends Bronze |
| `bronze_to_silver.ipynb` | landing_timestamp, table_name, merge_keys, load_type | Filters the current Bronze batch and applies FULL, APPEND or MERGE |
| `gold_patient_360.ipynb` | None | Rebuilds patient profile and test-summary table |
| `gold_hospital_daily_summary.ipynb` | None | Rebuilds daily hospital test activity |
| `gold_lab_test_trends.ipynb` | None | Rebuilds monthly test trends |

Run the calendar once before Gold. Normal orchestration is landing → Bronze → Silver → Gold. ADF supplies widgets for the two reusable ingestion notebooks.

## Catalog naming

The original implementation uses **two catalog names in code**: the landing volume is `/Volumes/adbrizvihospital/landing/landing_volume/`, and tables are under `rizvihospitals_tables`. Create that layout or change the notebook references consistently. The existing `calender` table spelling is retained because Gold notebooks reference it.

## Loading details

- FULL overwrites Silver with the current batch.
- APPEND adds rows; repeat execution is not protected by a processed-file ledger.
- MERGE uses configured keys. Against an existing target it drops duplicate source keys, updates matches while preserving the original insertion timestamp and inserts new keys. The first-create path writes the batch without that deduplication.
- Silver returns processed input row count; it is not an inserted/updated-row reconciliation metric.

Notebook outputs and interactive widget metadata were removed for publication. See [portfolio changes](../docs/portfolio-changes.md) for the original filenames.
