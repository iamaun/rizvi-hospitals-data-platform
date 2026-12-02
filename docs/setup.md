# Setup and first run

These steps describe a reference deployment adapted to the included portfolio files. They do not deploy resources automatically. Replace public placeholders locally or in your deployment environment. Use only synthetic data.

## 1. Provision and connect services

Create Azure Data Factory, ADLS Gen2 with hierarchical namespace, Azure SQL Database for metadata, Key Vault, Azure Databricks with Unity Catalog enabled, a Databricks access connector and a Logic App. Use a PostgreSQL database as the relational source. Service provisioning and networking must match your subscription.

Create `source` and `landing` storage containers. Reserve a separate managed-storage path for Unity Catalog tables; do not overlap its managed root with the landing external-volume path. Grant ADF's managed identity and the Databricks access connector suitable storage access. Grant only the data and secret access needed for the demo.

## 2. Create reference data and metadata

1. In PostgreSQL, run `sql/source/01_postgres_schema.sql`, followed by `02_seed_demo.sql`. Those scripts create the three relational sample entities.
2. In Azure SQL, run `sql/metadata/01_control_tables.sql`, then `02_seed_configuration.sql`. The seed supplies five source and three Gold configurations.
3. Upload `data/sample/insurance_providers.csv` to `source/insurance_providers/` and `lab_results.csv` to `source/lab_results/`. Retain the source schemas expected by the notebooks. The other CSVs document the PostgreSQL fixture.
4. Keep these seed operations limited to a fresh demo environment. They skip existing keys rather than overwriting operational configuration.

The reference DDL was reconstructed from fields consumed in the pipeline JSON. It is not an export of the owner's Azure SQL instance.

## 3. Configure Databricks

Create the `rizvihospitals_tables` catalog with `bronze`, `silver` and `gold` schemas. Create `adbrizvihospital.landing.landing_volume` as an external volume pointing to the `landing` container. Use the access connector's managed identity through a Unity Catalog storage credential and external location. Grant the notebook execution identity access to the volume and target schemas.

Import all six `adb/*.ipynb` notebooks into `/Shared/rizvi-hospitals-data-platform/adb`. Workspace notebook names must match the file stems. Run `prepare_calendar` once. The source notebook is Python, calendar SQL, and the Gold notebooks use SQL magic cells followed by Python count-return cells.

## 4. Configure ADF

Import the native object folders from `adf/` or use `/adf` as the Git root for a separate test factory. Reconfigure linked services with your storage URL, workspace URL, cluster ID, Key Vault URL and database values. `LS_PostgreSql1` currently uses `neondb` as its database placeholder value; change it if necessary.

Create Key Vault secrets `postgres-password`, `metadata-db-password` and `adb-token`. Verify all five linked services. Configure the Databricks identity and compute so ADF-triggered notebooks can access Unity Catalog. Check dataset references and catalog permissions before a full run.

## 5. Configure email and schedule

Follow `logic-apps/README.md`. The request must use the exact key `email_receipients`, retained to match the ADF payload. Use dynamic fields in the email action rather than fixed test text. Resolve the signed callback securely in the deployed factory; never commit it. Test the notification separately with a synthetic payload, then test a master run.

Choose the daily schedule and timezone in ADF. No specific execution time is assumed here. Notifications run after completion; daily delivery depends on the daily trigger actually firing.

## 6. Run and validate

Run `PL_MASTER`. Confirm five source entities in Silver and three Gold tables. Use the queries under `validation/` and record real run IDs and results in `screenshots/README.md`. Run an incremental patient update, no-new-data scenario and controlled failure before claiming reliable reruns.

Connect `analytics/dashboard_queries.sql` to Databricks AI/BI dashboard datasets. Use the Genie guidance to configure natural-language access to Gold. Workspace exports and screenshots should be added from your own execution.
