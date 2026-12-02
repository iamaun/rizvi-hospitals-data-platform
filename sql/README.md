# Reference database setup

These scripts are **new reference setup files reconstructed from the exported pipeline and notebook interfaces**. They are not live database exports. Run them only in a fresh synthetic demo database and compare against your actual schema before adapting an existing environment.

1. PostgreSQL: `source/01_postgres_schema.sql`, then `source/02_seed_demo.sql`.
2. Azure SQL: `metadata/01_control_tables.sql`, then `metadata/02_seed_configuration.sql`.

Three control tables drive ingestion: `ctrl.table_config`, `ctrl.watermark` and `ctrl.audit_log`. The eight seed rows describe five source-to-silver objects and three Gold objects. Initial watermarks exist only for patient MERGE and lab APPEND.

Existing keys are retained. No DELETE or DROP statement is used. If the intended configuration differs, inspect and update the specific rows deliberately. The deployed metadata schema remains the authority for an existing factory.
