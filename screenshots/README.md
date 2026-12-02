# Execution evidence

Seven owner-supplied screenshots were added on **2 December 2026**: four ADF execution captures and three Databricks consumption captures. The master pipeline run ID is visible; the consumption captures have not been tied to that run.

## Successful master pipeline run

![Successful PL_MASTER run with its four child calls](master-pipeline-run.webp)

Azure Data Factory Monitor shows **PL_MASTER** succeeded in `adf-rizvi-hospitals`, with master run ID **`f22b54e4-83bf-4d3b-9060-1100236ee27b`**. All four Execute Pipeline activities show **Succeeded**:

| Activity | Displayed duration |
| --- | --- |
| Source to Silver ADLS CSV | 10m 1s |
| Source to Silver Postgres | 10m 5s |
| Silver to Gold | 1m 45s |
| Send Email | 32s |

The displayed run starts are dated 2 December 2026. The UI timezone is not shown, so no timezone conversion is inferred. Successful execution of Send Email establishes the ADF call outcome; the actual email content and delivery still need their own screenshot.

## Source-to-Silver child pipeline

![Successful source-to-silver lookup, ForEach and child executions](source-to-silver-main-run.webp)

The breadcrumb links **PL_SOURCE_TO_SILVER_MAIN** to **PL_MASTER**. The activity list shows a successful source-table Lookup, successful ForEach, three successful audit-start Script activities and three successful inner-pipeline calls.

![Source-to-silver successful orchestration canvas](source-to-silver-main-canvas.webp)

This additional canvas view shows the Lookup-to-ForEach structure. The red dependency arrow represents the configured failure path; it does not mean that a failure occurred in this successful run.

## Per-table inner pipeline

![Successful inner ingestion, Bronze and Silver notebook execution](source-to-silver-inner-run.webp)

The breadcrumb continues from PL_MASTER through PL_SOURCE_TO_SILVER_MAIN to **PL_SourcetoSilverInner**. The canvas shows successful table-detail lookup, start-time variable, load-type check, source Switch, Landing to Bronze notebook, Bronze to Silver notebook, success-audit update and watermark-update condition. The screenshot does not show the table parameter, source/target row counts or watermark values, so incremental correctness still needs before/after evidence.

## Dashboard executive overview

![Rizvi Hospitals Clinical Lab Analytics executive overview](dashboard-overview.webp)

The screenshot shows the **Rizvi Hospitals – Clinical Lab Analytics** dashboard, with Executive Overview, Hospital Performance, Lab Test Trends and Patient Insights tabs. Only Executive Overview is open. Its displayed KPIs are 5,003 patients, 8,248 lab tests, 50 hospitals, 22.2% abnormal rate, 8.3% critical rate and 13.2% patients with a critical result. The displayed source is `rizvihospitals_tables.gold`. Charts show test volume by test type and patients by worst result.

This is a dashboard view in the editor/draft context; it is not a public dashboard export or a query reconciliation result.

## Genie Agent answer

![Rizvi Hospitals Genie Agent hospital patient counts](genie-answer.webp)

The question asks for hospitals by patient count. The **Rizvi Hospital Daily Summary and Patient Insights** agent returns a narrative and a bar chart. The agent description and configuration panel are visible. The answer describes 50 hospitals and 5,000 patients overall. **Show code** is present but not expanded, so the generated SQL is not visible.

## Genie ONE answer

![Genie ONE hospital-wise lab test results](genie-one.webp)

The question asks for hospital-wise lab-test counts. Genie ONE returns a chart and highlights for 50 hospitals, with a statement that the data comes from the Gold hospital daily summary table. **Show generated code** is collapsed; SQL validation is still needed.

## Reading these results

The dashboard displays **5,003** patients while the Genie Agent response describes **5,000**. The images do not establish whether filters, refresh timing, joins or data versions explain the difference. Compare the generated SQL and the dashboard dataset query against the same refreshed Gold snapshot before claiming reconciled totals.

Displayed counts are evidence of what the interfaces showed, not measurements of ingestion throughput. They are separate from the small synthetic fixture included in `data/sample/`.

## Evidence still needed

| Filename | What to capture | Priority |
| --- | --- | --- |
| audit-log.png | ctrl.audit_log rows for that same master run, with table/stage/status/counts | High |
| watermark-before-after.png | Watermark values before and after a successful incremental patient load | High |
| patient-merge.png | One synthetic patient key before/after an update, unchanged key count and preserved insert timestamp | High |
| gold-table-preview.png | The three Gold table names and SQL count results from the same snapshot | High |
| daily-status-email.png | Actual dynamic email with subject, run summary and table statuses | High |
| unity-catalog.png | Catalog/schema tree, Bronze/Silver/Gold tables and landing volume | High |
| genie-generated-sql.png | Expanded Show code for the supplied question, plus matching direct SQL result | High |
| daily-trigger.png | Daily ADF trigger schedule, timezone and started state | Useful |
| logic-app-workflow.png | HTTP trigger → HTML table/Compose → send-email workflow | Useful |
| dashboard-hospital-performance.png | Hospital Performance dashboard page | Useful |
| dashboard-lab-trends.png | Lab Test Trends dashboard page | Useful |
| dashboard-patient-insights.png | Patient Insights dashboard page | Useful |

Show only synthetic data and remove credentials or signed callback URLs before adding future captures. Use the same master run and Gold snapshot where possible so the evidence connects from ingestion to reporting.
