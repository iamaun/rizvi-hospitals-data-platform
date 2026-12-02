# Rizvi Hospitals | Metadata-Driven Healthcare Data Platform

A healthcare data engineering portfolio project by **Aun Rizvi**. PostgreSQL hospital records and partner CSV feeds flow through reusable Azure Data Factory pipelines into a Bronze–Silver–Gold lakehouse on Azure Databricks.

The goal is to bring patient, hospital, insurance and laboratory information into consistent reporting datasets, while tracking which tables ran, how they were loaded and whether processing succeeded.

![Rizvi Hospitals architecture](docs/architecture.svg)

## What I built

| Area | Implementation |
| --- | --- |
| Ingestion | Two source types: PostgreSQL and ADLS CSV feeds; SQL metadata selects the source and target |
| Processing | Parameterized PySpark notebooks with FULL, APPEND and MERGE loading |
| Lakehouse | Append-only Bronze batches, Silver current-state/append tables and three curated Gold tables |
| Orchestration | Five core ADF pipelines with a shared run ID, audit status and processed row counts |
| Governance | Unity Catalog schemas and governed landing-volume access; Key Vault references for connection credentials |
| Notifications | ADF builds a run-status payload for Logic Apps email summaries after pipeline completion |
| Consumption | Databricks AI/BI dashboards, Genie Agents and Genie ONE for visual and natural-language exploration |

**Scope:** a learning and portfolio implementation using synthetic healthcare data. Pipeline and notebook code is included. Successful master and child pipeline runs, the dashboard, Genie Agent and Genie ONE are shown in the [execution evidence](screenshots/README.md). The master run shows both source branches, Gold processing and the email pipeline call succeeded. An audit query and received HTML status email are linked to the same master run ID. Logic Apps workflow and all four dashboard pages are shown; a sanitized workflow export is still pending. The analytics folder supplies reproducible queries and setup instructions. Newly supplied setup scripts and email examples are reference implementations, not exports of live Azure resources.

## Screenshots from the implementation

[![Successful Rizvi Hospitals master pipeline run](screenshots/master-pipeline-run.webp)](screenshots/master-pipeline-run.webp)

ADF Monitor shows a successful master run with both source-to-silver branches, Silver-to-Gold and Send Email calls succeeded. The [evidence gallery](screenshots/README.md) includes the child-pipeline execution captures and visible master run ID.

[![Rizvi Hospitals dashboard executive overview](screenshots/dashboard-overview.webp)](screenshots/dashboard-overview.webp)

The dashboard capture displays 50 hospitals, 5,003 patients and 8,248 lab tests. The gallery also includes Hospital Performance, Lab Test Trends and Patient Insights, plus the [matching audit log and delivered status email](screenshots/README.md#audit-log-for-the-master-run). These are displayed snapshot values, separate from the tiny repository fixture. See the [evidence gallery](screenshots/README.md) for Genie Agent and Genie ONE answers and verification notes.

## Data and reporting

| Source | Entity | Silver strategy |
| --- | --- | --- |
| PostgreSQL | hospitals | FULL |
| PostgreSQL | doctors | FULL |
| PostgreSQL | patients | MERGE on patient_id; extract using updated_at |
| CSV | insurance_providers | FULL |
| CSV | lab_results | APPEND; select files using their modification time |

| Gold table | Grain | Questions it supports |
| --- | --- | --- |
| `patient_360` | Patient | Which hospital and insurer serve a patient? What is their test history summary? |
| `hospital_daily_summary` | Hospital and observed test date | How many tests and patients were recorded? What share were abnormal or critical? |
| `lab_test_trends` | Test name and observed calendar month | How do test volume and abnormal-result rates vary over time? |

The calendar dimension supports consistent date attributes. Gold uses joins, CTEs, aggregations and LAG window functions. Read the [data model](docs/data-model.md) for grain assumptions and missing-period behavior.

## Explore the implementation

| Folder | Start here |
| --- | --- |
| [`adf/`](adf/README.md) | Pipeline exports, datasets, linked services and factory configuration |
| [`adb/`](adb/README.md) | All six Databricks notebooks in one folder |
| [`sql/`](sql/README.md) | Reference source schema and metadata setup |
| [`data/`](data/README.md) | Small synthetic CSV fixtures and dictionary |
| [`logic-apps/`](logic-apps/README.md) | Email schema, sample payload and designer steps |
| [`analytics/`](analytics/README.md) | Dashboard queries, layout and Genie instructions |
| [`mappings/`](mappings/README.md) | Source-to-target workbook and summary |
| [`validation/`](validation/README.md) | Reconciliation queries and execution scenarios |
| [`screenshots/`](screenshots/README.md) | Pipeline runs, matching audit/email, Logic Apps, four dashboard pages and Genie evidence |
| [`docs/`](docs/README.md) | Setup, architecture, walkthrough and troubleshooting |

## Run it

1. Follow the [Azure and Databricks setup guide](docs/setup.md).
2. Create the reference PostgreSQL tables and Azure SQL control tables; seed configuration and watermarks.
3. Upload the partner CSV samples to the source container, then import the six notebooks into `/Shared/rizvi-hospitals-data-platform/adb`.
4. Configure the ADF linked services, storage access and notification workflow. All public resource values are placeholders.
5. Build the calendar once, then run `PL_MASTER` with a synthetic dataset.
6. Run the [validation scenarios](validation/README.md), save real evidence, then connect dashboard and Genie consumption.

For a local structural check requiring only Python 3:

```bash
python scripts/validate_repository.py
```

This validates repository wiring and file safety. It does not execute Spark, ADF, Azure SQL or Logic Apps.

## Design notes

- ADF handles orchestration and extraction; Databricks performs transformations and Delta table writes.
- Configuration lives in `ctrl.table_config`; incremental state lives in `ctrl.watermark`; run history lives in `ctrl.audit_log`.
- Bronze retains batch lineage. Silver chooses a write strategy from metadata. Gold rebuilds the reporting datasets.
- Existing working integrations remain at [RizviHospital_RepoAdf](https://github.com/iamaun/RizviHospital_RepoAdf) and [RizviHospital_RepoAdb](https://github.com/iamaun/RizviHospital_RepoAdb). This repository is the consolidated portfolio snapshot.
- Resource values, notebook paths and metadata were adapted for this repository. See [provenance](docs/provenance.json) and [changes](docs/portfolio-changes.md).

## Validation and limitations

No cloud benchmark, accuracy percentage, production deployment or row-volume claim is inferred from the code. Current limitations include end-of-run watermarks, replay duplication in append paths and Gold execution after an upstream failure. See [known limitations](docs/limitations.md) before reusing this as an operational system.

Run results and screenshots should be recorded in [the evidence index](screenshots/README.md). The reference fixture contains 2 hospitals, 2 doctors, 3 patients, 2 insurers and 4 laboratory results; those are sample sizes, not cloud processing metrics.

## Credits

Rizvi Hospitals was implemented while following Narender Kumar / DataBeli's healthcare platform project. The original learning reference is called CareSync. See [ATTRIBUTION.md](ATTRIBUTION.md) for source links and reuse notes. The paid project documentation is not redistributed here.
