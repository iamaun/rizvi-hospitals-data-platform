# Known limitations

1. Watermarks advance to `SYSUTCDATETIME()` after Silver, which can skip updates arriving during extraction. Use a captured, bounded high watermark before operational reuse.
2. Gold is allowed to run after upstream failure. It can combine fresh and stale tables. Require successful dependencies or publish a completeness indicator.
3. Bronze and APPEND paths lack batch/file replay protection. Repeated execution can duplicate records.
4. Existing-target MERGE uses `dropDuplicates(keys)` without deterministic newest-row ordering. The initial-create path does not deduplicate first.
5. Silver's returned count is input rows before merge deduplication; `records_written` is not a verified actual write count.
6. Missing landing paths exit Bronze successfully, but Silver can still fail if the Bronze table has never existed. Validate the full empty-batch path.
7. CSV schema is inferred. Explicit schemas, null/key checks and quarantine are useful extensions but are not part of the current Silver implementation.
8. Source deletes, schema drift and overlapping incremental runs have no complete reconciliation policy.
9. LAG follows observed rows, so gaps in calendar dates/months affect trend interpretation.
10. Branching and Git integration do not prove automated CI/CD. This repository does not contain a deployed release pipeline or verified cloud test results.

These are portfolio design tradeoffs and improvement opportunities. Do not describe this learning project as a production hospital system.
