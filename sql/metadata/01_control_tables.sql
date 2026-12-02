-- Azure SQL / T-SQL: reference schema reconstructed from pipeline field usage.
IF SCHEMA_ID('ctrl') IS NULL EXEC('CREATE SCHEMA ctrl');
GO
IF OBJECT_ID('ctrl.table_config', 'U') IS NULL
CREATE TABLE ctrl.table_config (
    table_id INT NOT NULL PRIMARY KEY,
    source_system NVARCHAR(100) NOT NULL,
    source_schema_name NVARCHAR(128) NULL,
    source_table_name NVARCHAR(128) NULL,
    source_file_format NVARCHAR(30) NULL,
    source_path NVARCHAR(1000) NULL,
    bronze_table_name NVARCHAR(128) NULL,
    silver_table_name NVARCHAR(128) NULL,
    gold_table_name NVARCHAR(128) NULL,
    load_type NVARCHAR(10) NOT NULL CHECK (load_type IN ('FULL','APPEND','MERGE')),
    watermark_column NVARCHAR(128) NULL,
    merge_keys NVARCHAR(1000) NULL,
    stage NVARCHAR(30) NOT NULL,
    is_active BIT NOT NULL DEFAULT 1
);
GO
IF OBJECT_ID('ctrl.watermark', 'U') IS NULL
CREATE TABLE ctrl.watermark (
    table_id INT NOT NULL PRIMARY KEY REFERENCES ctrl.table_config(table_id),
    watermark_value DATETIME2(6) NOT NULL,
    updated_at DATETIME2(6) NOT NULL DEFAULT SYSUTCDATETIME()
);
GO
IF OBJECT_ID('ctrl.audit_log', 'U') IS NULL
CREATE TABLE ctrl.audit_log (
    audit_id BIGINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    adf_run_id NVARCHAR(100) NOT NULL,
    table_id INT NOT NULL REFERENCES ctrl.table_config(table_id),
    stage NVARCHAR(30) NOT NULL,
    status NVARCHAR(20) NOT NULL CHECK (status IN ('IN_PROGRESS','SUCCESS','FAILED')),
    start_time DATETIME2(6) NOT NULL,
    end_time DATETIME2(6) NULL,
    records_written BIGINT NULL
);
GO
