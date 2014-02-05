/*
 * Retail Analytics Data Warehouse
 * Project #33 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, SSRS
 * Created: 2012
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'RetailDW')
BEGIN
    ALTER DATABASE RetailDW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE RetailDW;
END
GO

CREATE DATABASE RetailDW
ON PRIMARY
(
    NAME = 'RetailDW_Data',
    FILENAME = 'C:\SQLData\RetailDW_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'RetailDW_Log',
    FILENAME = 'C:\SQLData\RetailDW_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE RetailDW SET RECOVERY SIMPLE;
ALTER DATABASE RetailDW SET AUTO_UPDATE_STATISTICS ON;
GO

USE RetailDW;
GO

PRINT 'Database RetailDW created successfully';
PRINT 'Project: Retail Analytics Data Warehouse';
PRINT 'Description: Product, store, and customer performance analysis';
GO
