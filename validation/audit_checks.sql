-- Azure SQL / T-SQL: substitute a real master run ID.
DECLARE @run_id NVARCHAR(100) = 'REPLACE_WITH_MASTER_RUN_ID';
SELECT c.table_id,COALESCE(c.source_table_name,c.gold_table_name) AS object_name,
       a.stage,a.status,a.start_time,a.end_time,a.records_written
FROM ctrl.audit_log a JOIN ctrl.table_config c ON a.table_id=c.table_id
WHERE a.adf_run_id=@run_id ORDER BY a.table_id;

-- Missing configured tables: expect none after a complete fresh run.
SELECT c.table_id,COALESCE(c.source_table_name,c.gold_table_name) AS object_name
FROM ctrl.table_config c
WHERE c.is_active=1 AND NOT EXISTS (
 SELECT 1 FROM ctrl.audit_log a WHERE a.adf_run_id=@run_id
 AND a.table_id=c.table_id AND a.stage=c.stage AND a.status='SUCCESS'
);

SELECT * FROM ctrl.watermark ORDER BY table_id;
-- Save values before and after a controlled incremental run; ensure failed tables do not advance.
