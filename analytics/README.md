# Consumption: dashboards, Genie Agents and Genie ONE

The [evidence gallery](../screenshots/README.md) includes owner-supplied screenshots of the four Rizvi Hospitals dashboard pages (Executive Overview, Hospital Performance, Lab Test Trends and Patient Insights), a Genie Agent answer/chart and a Genie ONE answer/chart. Original workspace exports and generated SQL captures have not yet been supplied. The SQL and setup notes here are a reference pack for reproducing the consumption layer against the three included Gold tables.

## AI/BI dashboard layout

Use `dashboard_queries.sql` as separate query datasets. Suggested pages:

| Page | Visuals |
| --- | --- |
| Executive overview | Patient count, active reporting hospitals, test count, abnormal/critical counts |
| Patient demographics and coverage | Patients by state, gender and insurer |
| Hospital performance | Daily tests and abnormal/critical counts per hospital |
| Lab trends | Monthly test volume and abnormal-rate percentage |

Counts from the daily fact describe hospitals with recorded lab activity, not all hospitals in the hospital master. Patient figures from patient_360 depend on unique patient grain. Label filters and units clearly.

## Genie Agent setup

Configure a Genie space/agent with only the three Gold tables and access permissions appropriate to its audience. Add descriptions of grain, join keys and rate units from `docs/data-model.md`. Include these instructions:

- Use patient_360 for patient counts and demographics. Do not sum patient-level test counts after joining to a daily fact.
- Use hospital_daily_summary for hospital/date lab activity, and lab_test_trends for monthly test metrics.
- Abnormal-rate changes are percentage-point differences. Missing calendar periods are not filled by the existing Gold code.
- This is synthetic portfolio data, not a clinical decision system.

Validate answers using the SQL query pack. Example questions: Which state has the most patients? Which hospital recorded the most tests? How did the abnormal rate change by test and month?

## Genie ONE

Where the workspace provides Genie ONE, connect the governed Gold datasets and existing Genie context using the workspace's available configuration. Verify answers and access boundaries with the same benchmark questions. Workspace availability and UI can differ; these files do not provision or impersonate a deployed Genie ONE interface.

The six consumption screenshots are kept in `screenshots/` and linked from the gallery. Add a sanitized dashboard export when available, with export date and source table names. Capture the generated SQL and compare it with direct SQL results before treating natural-language answers as reconciled.
