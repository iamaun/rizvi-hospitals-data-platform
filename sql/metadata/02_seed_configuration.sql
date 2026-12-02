-- Azure SQL: eight reference objects; preserve existing table IDs.
INSERT INTO ctrl.table_config
    (table_id, source_system, source_schema_name, source_table_name,
     source_file_format, source_path, bronze_table_name, silver_table_name,
     gold_table_name, load_type, watermark_column, merge_keys, stage, is_active)
SELECT s.* FROM (VALUES
 (1,N'neon_postgres',N'public',N'hospitals',N'parquet',NULL,N'hospitals',N'hospitals',NULL,N'FULL',NULL,NULL,N'SOURCE_TO_SILVER',1),
 (2,N'neon_postgres',N'public',N'doctors',N'parquet',NULL,N'doctors',N'doctors',NULL,N'FULL',NULL,NULL,N'SOURCE_TO_SILVER',1),
 (3,N'neon_postgres',N'public',N'patients',N'parquet',NULL,N'patients',N'patients',NULL,N'MERGE',N'updated_at',N'patient_id',N'SOURCE_TO_SILVER',1),
 (4,N'adls_csv',NULL,N'lab_results',N'csv',N'lab_results',N'lab_results',N'lab_results',NULL,N'APPEND',N'reported_at',NULL,N'SOURCE_TO_SILVER',1),
 (5,N'adls_csv',NULL,N'insurance_providers',N'csv',N'insurance_providers',N'insurance_providers',N'insurance_providers',NULL,N'FULL',NULL,NULL,N'SOURCE_TO_SILVER',1),
 (6,N'silver',NULL,NULL,NULL,NULL,NULL,NULL,N'patient_360',N'FULL',NULL,NULL,N'SILVER_TO_GOLD',1),
 (7,N'silver',NULL,NULL,NULL,NULL,NULL,NULL,N'hospital_daily_summary',N'FULL',NULL,NULL,N'SILVER_TO_GOLD',1),
 (8,N'silver',NULL,NULL,NULL,NULL,NULL,NULL,N'lab_test_trends',N'FULL',NULL,NULL,N'SILVER_TO_GOLD',1)
) s(table_id,source_system,source_schema_name,source_table_name,source_file_format,source_path,
    bronze_table_name,silver_table_name,gold_table_name,load_type,watermark_column,merge_keys,stage,is_active)
WHERE NOT EXISTS (SELECT 1 FROM ctrl.table_config t WHERE t.table_id=s.table_id);

INSERT INTO ctrl.watermark(table_id,watermark_value)
SELECT s.table_id, CAST('1900-01-01T00:00:00' AS DATETIME2(6))
FROM (VALUES (3),(4)) s(table_id)
WHERE NOT EXISTS (SELECT 1 FROM ctrl.watermark w WHERE w.table_id=s.table_id);

SELECT * FROM ctrl.table_config ORDER BY table_id;
SELECT * FROM ctrl.watermark ORDER BY table_id;
-- CSV selection in the exported pipeline uses file modified time, not reported_at values.
