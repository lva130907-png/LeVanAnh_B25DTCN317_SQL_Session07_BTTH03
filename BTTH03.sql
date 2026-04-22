CREATE DATABASE BTTH03;
USE BTTH03;

SELECT ID
FROM Regions
WHERE RegionName = 'Miền Bắc';

SELECT ID
FROM Stores
WHERE RegionId IN (
    SELECT ID
    FROM Regions
    WHERE RegionName = 'Miền Bắc'
);

SELECT Name
FROM Staffs
WHERE StoreId IN (
    SELECT ID
    FROM Stores
    WHERE RegionId IN (
        SELECT ID
        FROM Regions
        WHERE RegionName = 'Miền Bắc'
    )
);