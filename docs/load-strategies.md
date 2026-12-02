# Loading strategies

| Strategy | Example | Implementation | Replay consideration |
| --- | --- | --- | --- |
| FULL | Hospitals, doctors, insurers | Extract all rows and overwrite Silver | Bronze still appends repeated batches |
| APPEND | Lab-result files | Copy files modified after watermark and append Silver | No explicit processed-file ledger; replay can duplicate rows |
| MERGE | Patients | Extract updated_at above watermark; upsert using patient_id | Existing-target source deduplication is not ordered by newest update |

Bronze preserves source batches with landing timestamp. Silver selects only the current batch. Gold tables are full rebuilds.

The existing watermark is an end-of-run clock value. A safer future extraction design captures a high boundary before extraction, reads a bounded window and advances to that same boundary only after successful writes. File watermarks must use file modification semantics, not a record's `reported_at` field. Late updates, equal timestamps, deletion handling and overlapping runs need explicit policies.

No exactly-once, general idempotency or CDC-delete support is claimed for this snapshot.
