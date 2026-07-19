-- ===========================================
-- Project : Food Delivery Analytics
-- Database Creation
-- ===========================================

IF DB_ID('FoodDeliveryDB') IS NOT NULL
BEGIN
    ALTER DATABASE FoodDeliveryDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE FoodDeliveryDB;
END
GO

CREATE DATABASE FoodDeliveryDB;
GO

USE FoodDeliveryDB;
GO

PRINT 'Database Created Successfully';