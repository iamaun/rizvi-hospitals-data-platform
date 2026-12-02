# Changes made for this portfolio

The working ADF and Databricks repositories remain unchanged. This snapshot applies:

- Rizvi Hospitals branding throughout the new documentation and mapping workbook.
- Six notebooks collected directly under `adb/`, with shorter, consistent names.
- ADF notebook paths remapped to `/Shared/rizvi-hospitals-data-platform/adb`; Gold names resolve dynamically using `gold_<table_name>`.
- Workspace, cluster, storage, SQL and Key Vault endpoints replaced with `YOUR_*` placeholders.
- Email contact values replaced with example addresses and signed callback values removed.
- Email Web activity changed to use the global callback parameter with secure input/output.
- Email count expression aligned with its SQL alias (`Count`) and Gold audit activity reference aligned with `Silver To Gold`.
- Saved widget values, execution outputs and interactive notebook metadata removed.
- Development-only test pipeline/notebook omitted from the portfolio walkthrough.
- New reference SQL, synthetic samples, validation queries, analytics queries and setup instructions added; these are labelled separately from exported source.

| Original notebook | Portfolio notebook |
| --- | --- |
| landing_to_bronze.ipynb | adb/landing_to_bronze.ipynb |
| BRONZE _TO_SILVER.ipynb | adb/bronze_to_silver.ipynb |
| Prepare Calender Tabl.ipynb | adb/prepare_calendar.ipynb |
| Gold/NB_patient_360.ipynb | adb/gold_patient_360.ipynb |
| Gold/NB_hospital_daily_summary.ipynb | adb/gold_hospital_daily_summary.ipynb |
| Gold/NB_lab_test_trends.ipynb | adb/gold_lab_test_trends.ipynb |

Refresh snapshots deliberately after changes in the working repositories. Record the source revision in provenance. Do not silently copy portfolio paths back into an active factory without importing the corresponding notebooks and testing them.
