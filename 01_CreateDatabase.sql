
-- NovaStore Database
-- Database creation script

IF DB_ID('NovaStoreDB') IS NULL
BEGIN
    CREATE DATABASE NovaStoreDB;
    PRINT 'NovaStoreDB database created successfully.';
END
ELSE
BEGIN
    PRINT 'NovaStoreDB database already exists.';
END;
GO
