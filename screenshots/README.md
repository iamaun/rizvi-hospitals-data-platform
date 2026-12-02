# Execution evidence

Thirteen owner-supplied screenshots were added on **2 December 2026**: four ADF execution captures, an Azure SQL audit result, a received status email, a Logic Apps workflow, four dashboard pages and two Genie interfaces. The audit query and email use the same master run ID shown in ADF Monitor. Dashboard and Genie captures have not been independently tied to that run.

## Successful master pipeline run

![Successful PL_MASTER run with its four child calls](master-pipeline-run.webp)

Azure Data Factory Monitor shows **PL_MASTER** succeeded in `adf-rizvi-hospitals`, with master run ID **`f22b54e4-83bf-4d3b-9060-1100236ee27b`**. All four Execute Pipeline activities show **Succeeded**:

| Activity | Displayed duration |
| --- | --- |
| Source to Silver ADLS CSV | 10m 1s |
| Source to Silver Postgres | 10m 5s |
| Silver to Gold | 1m 45s |
| Send Email | 32s |

The displayed run starts are dated 2 December 2026. The UI timezone is not shown, so no timezone conversion is inferred. The received status email and its matching run ID are shown below.

## Source-to-Silver child pipeline

![Successful source-to-silver lookup, ForEach and child executions](source-to-silver-main-run.webp)

The breadcrumb links **PL_SOURCE_TO_SILVER_MAIN** to **PL_MASTER**. The activity list shows a successful source-table Lookup, successful ForEach, three successful audit-start Script activities and three successful inner-pipeline calls.

![Source-to-silver successful orchestration canvas](source-to-silver-main-canvas.webp)

This additional canvas view shows the Lookup-to-ForEach structure. The red dependency arrow represents the configured failure path; it does not mean that a failure occurred in this successful run.

## Per-table inner pipeline

![Successful inner ingestion, Bronze and Silver notebook execution](source-to-silver-inner-run.webp)

The breadcrumb continues from PL_MASTER through PL_SOURCE_TO_SILVER_MAIN to **PL_SourcetoSilverInner**. The canvas shows successful table-detail lookup, start-time variable, load-type check, source Switch, Landing to Bronze notebook, Bronze to Silver notebook, success-audit update and watermark-update condition. The screenshot does not show the table parameter, source/target row counts or watermark values, so incremental correctness still needs before/after evidence.

## Audit log for the master run

![Azure SQL audit rows filtered by the master pipeline run ID](audit-log.webp)

The query filters `ctrl.audit_log` using **`f22b54e4-83bf-4d3b-9060-1100236ee27b`**, matching the ADF Monitor screenshot. The result reports **8 rows**, all with **SUCCESS**: five SOURCE_TO_SILVER records and three SILVER_TO_GOLD records.

| table_id | Stage | Displayed records_written |
| --- | --- | --- |
| 1 | SOURCE_TO_SILVER | 51 |
| 2 | SOURCE_TO_SILVER | 502 |
| 3 | SOURCE_TO_SILVER | 0 |
| 4 | SOURCE_TO_SILVER | 0 |
| 5 | SOURCE_TO_SILVER | 30 |
| 6 | SILVER_TO_GOLD | 5,003 |
| 7 | SILVER_TO_GOLD | 6,711 |
| 8 | SILVER_TO_GOLD | 78 |

These are the audit field values for this run. In the current Silver notebook, the returned value represents processed input rows; it is not a complete target-table size or independently reconciled inserted/updated count. Zero-count records should be interpreted with their load strategy and source state. The screenshot does not show the table_config mapping, so entity names are not inferred from table IDs here.

## Delivered run-status email

![Received Rizvi Hospitals success email with audit summary](daily-status-email.webp)

The received message has subject **DEV| SUCCESS | RIZVI HOSPITALS MASTER RUN** and a rendered HTML audit table. Its visible rows contain the same master run ID and values as the Azure SQL capture. Seven rows are visible in the image; the bottom of the message is cropped.

This demonstrates receipt of a dynamic status email for this run. A daily trigger screenshot is still needed to document recurring scheduling.

## Logic Apps workflow

![RizviHospital Logic Apps workflow designer](logic-app-workflow.webp)

The designer for **RizviHospital-logic-apps** shows **When an HTTP request is received → Create HTML table → Compose → Send email (V2)** using the Gmail connector. The screenshot documents the workflow structure; a sanitized workflow JSON export is still pending.

## Dashboard executive overview

![Rizvi Hospitals Clinical Lab Analytics executive overview](dashboard-overview.webp)

The screenshot shows the **Rizvi Hospitals – Clinical Lab Analytics** dashboard, with Executive Overview, Hospital Performance, Lab Test Trends and Patient Insights tabs. Only Executive Overview is open. Its displayed KPIs are 5,003 patients, 8,248 lab tests, 50 hospitals, 22.2% abnormal rate, 8.3% critical rate and 13.2% patients with a critical result. The displayed source is `rizvihospitals_tables.gold`. Charts show test volume by test type and patients by worst result.

This is a dashboard view in the editor/draft context; it is not a public dashboard export or a query reconciliation result.

## Dashboard: Hospital Performance

![Rizvi Hospitals Hospital Performance dashboard page](dashboard-hospital-performance.webp)

The page shows Hospital, Date Range and Weekday/Weekend filters, 8,248 lab tests, 1.23 average tests per active hospital-day, 22.2% abnormal rate and 8.3% critical rate. Visible charts include weekly test volume and critical results, hospitals ranked by abnormal rate, and test volume versus critical rate.

## Dashboard: Lab Test Trends

![Rizvi Hospitals Lab Test Trends dashboard page](dashboard-lab-trends.webp)

The page shows Test, Year and Quarter filters, 8,248 lab tests, 69.5% normal rate, 22.2% abnormal rate and 8.3% critical rate. Charts include monthly abnormal rates by test, result distribution and critical rate by test.

## Dashboard: Patient Insights

![Rizvi Hospitals Patient Insights dashboard page](dashboard-patient-insights.webp)

The page shows Gender, Age Band, State and Insurance Provider filters. Displayed KPIs are 5,003 patients, average age 41.5, average tests per patient 1.65 and 661 patients with a critical result. Visible charts include risk tier by age, gender mix, state counts and insurer comparisons.

The three additional page captures show **Edit draft** in the header, unlike the earlier Executive Overview draft/editor capture. They document the displayed dashboard views, not a public dashboard URL or dataset query export.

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
| watermark-before-after.png | Watermark values before and after a successful incremental patient load | High |
| patient-merge.png | One synthetic patient key before/after an update, unchanged key count and preserved insert timestamp | High |
| gold-table-preview.png | The three Gold table names and SQL count results from the same snapshot | High |
| unity-catalog.png | Catalog/schema tree, Bronze/Silver/Gold tables and landing volume | High |
| genie-generated-sql.png | Expanded Show code for the supplied question, plus matching direct SQL result | High |
| daily-trigger.png | Daily ADF trigger schedule, timezone and started state | Useful |

Show only synthetic data and remove credentials or signed callback URLs before adding future captures. Use the same master run and Gold snapshot where possible so the evidence connects from ingestion to reporting.
