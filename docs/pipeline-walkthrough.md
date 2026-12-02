# Pipeline walkthrough

## PL_MASTER

Starts the PostgreSQL and CSV source-to-silver paths in parallel. Passes the master run ID into both. Once both are completed, executes Gold, then calls the notification pipeline after Gold completion. `Completed` includes failure: Gold may use partially refreshed Silver. A green final master state alone is not a completeness guarantee.

## PL_SOURCE_TO_SILVER_MAIN

Looks up active `ctrl.table_config` records for the supplied source system. A ForEach starts a table audit record, calls the inner pipeline and records failures. A Fail activity propagates an inner failure.

## PL_SourcetoSilverInner

Reads the configuration, creates a batch timestamp and, for incremental sources, reads the stored watermark. The Switch chooses PostgreSQL extraction or file copy. PostgreSQL writes Parquet; partner CSVs are copied as binary files. Both use `landing/<source_system>/<table_name>/<batch_timestamp>/`.

The Bronze notebook adds landing/insert timestamps and appends records. Silver filters by this batch timestamp and chooses the metadata load strategy. SQL records status and the notebook's processed count. For incremental configurations the current implementation advances the watermark to the processing clock time after Silver success.

## PL_SILVER_TO_GOLD

Selects active Gold configurations. Resolves `/Shared/rizvi-hospitals-data-platform/adb/gold_<gold_table_name>` dynamically, executes each reporting notebook and records audit status and row count.

## PL_SEND_EMAIL

Reads audit rows for the parent run and counts non-success outcomes. Prepares subject, header and footer and posts a JSON envelope to Logic Apps. The Logic App formats the audit array as an HTML table and sends the message. See `logic-apps/` for the matching contract.
