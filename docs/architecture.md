# Architecture

![Rizvi Hospitals architecture](architecture.svg)

ADF reads source configuration and processing state from Azure SQL, extracts PostgreSQL records or copies modified partner files to a timestamped landing path, then executes reusable Databricks notebooks. Unity Catalog exposes the landing directory as a volume and governs table access. Key Vault provides the database and Databricks credentials used by linked services.

```mermaid
flowchart TD
  P["PostgreSQL: hospitals, doctors, patients"] --> A["ADF ingestion"]
  C["ADLS CSV: insurers and lab results"] --> A
  M["Azure SQL: metadata, watermarks, audit"] <--> A
  A --> L["ADLS landing: timestamped batches"]
  L --> B["Bronze: raw batch history"]
  B --> S["Silver: FULL, APPEND, MERGE"]
  S --> G["Gold: three reporting tables"]
  G --> D["AI/BI dashboards"]
  G --> N["Genie Agents and Genie ONE"]
  M --> E["Logic Apps: run-status email"]
```

The table catalog is `rizvihospitals_tables`; the landing-volume catalog is `adbrizvihospital`. Bronze preserves batches and lineage; Silver selects loading behavior; Gold produces defined reporting grains. GitHub stores versioned source and documentation. This snapshot does not establish automated deployment.
