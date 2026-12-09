USE Sample_Superstore
GO

-- Loading the data from the csv file.

-- Previously, I did the following on Linux with the original csv file:
-- 1. Converted the file to UTF-8.
-- 2. Changed the line endings from CRLF to just LF.
-- 3. Renamed the file to superstore.csv
-- This was done to avoid errors on Linux caused by encoding or line endings.

BULK INSERT dbo.raw_data
FROM '/var/opt/mssql/csv/superstore.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a', --\n
    TABLOCK
);

SELECT COUNT(*) FROM dbo.raw_data; -- expected: 9994
