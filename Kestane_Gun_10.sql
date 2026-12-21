USE Kestane;
GO

SELECT
    name AS TriggerName,
    OBJECT_NAME(parent_id) AS TableName
FROM sys.triggers
WHERE parent_class = 1;
GO

SELECT
    name AS ViewName
FROM sys.views;
GO

SELECT
    name AS IndexName,
    OBJECT_NAME(object_id) AS TableName
FROM sys.indexes
WHERE name IS NOT NULL
AND is_primary_key = 0;
GO

SELECT name, OBJECT_NAME(object_id) AS TableName
FROM sys.indexes
WHERE name IN ('IX_Borrowings_ReaderID', 'IX_Books_CategoryID');
GO

SELECT name AS TableName
FROM sys.tables
WHERE is_ms_shipped = 0
AND name <> 'sysdiagrams';
GO

SELECT name AS ProcedureName
FROM sys.procedures
WHERE is_ms_shipped = 0;
GO

SELECT
    name AS ForeignKeyName,
    OBJECT_NAME(parent_object_id) AS TableName
FROM sys.foreign_keys;
GO

SELECT name AS ProcedureName
FROM sys.procedures
WHERE name LIKE 'usp[_]insert%'
   OR name LIKE 'usp[_]getall%'
   OR name LIKE 'usp[_]update%'
   OR name LIKE 'usp[_]delete%'
ORDER BY name;
GO