-- This script prepares the MySQL database, creates all four tables,
-- defines relationships using primary and foreign keys, and loads data
-- from your CSV files.

-- Set a global variable to allow local data loading.
SET GLOBAL local_infile = 1;

-- 1. Create the database
CREATE DATABASE Salesreport;

-- 2. Switch to the new database
USE Salesreport;

-------------------------------------------------------------------------------------------------------

-- 3. Create the lookup tables with the updated Products table.

-- Table for Customers
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(255)
);

-- Table for Cities
CREATE TABLE Cities (
    CityID INT PRIMARY KEY,
    CityName VARCHAR(255),
    Country VARCHAR(255)
);

-- Table for Products, now including the budget data
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(255),
    `2017 Budgets`  DECIMAL(10, 2)
);

-------------------------------------------------------------------------------------------------------

-- 4. Create the main transaction table (SalesOrders) and define foreign key relationships.

CREATE TABLE ordersales (
    OrderNumber VARCHAR(20) PRIMARY KEY,
    OrderDate DATE NOT NULL,
    CustomerID INT NOT NULL,
    Channel VARCHAR(50),
    CurrencyCode CHAR(3),
    WarehouseCode VARCHAR(20),
    DeliveryRegionID INT,
    ProductID INT,
    OrderQuantity INT,
    UnitPrice DECIMAL(10,2),
    LineTotal DECIMAL(12,2),
    TotalUnitCost DECIMAL(12,2),

    -- Define the foreign key relationships
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    FOREIGN KEY (DeliveryRegionID) REFERENCES Cities(CityID)
);

-------------------------------------------------------------------------------------------------------
-- 5. Load data from your CSV files into the tables.
-- IMPORTANT: Make sure to replace the file paths with the exact location of your CSV files.

-- Load data into the Customers table
LOAD DATA LOCAL INFILE 'C:/customers.csv'
REPLACE INTO TABLE Customers
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;
-- Load data into the Cities table
LOAD DATA LOCAL INFILE 'C:/Regions.csv' 
REPLACE INTO TABLE Cities 
CHARACTER SET latin1
FIELDS TERMINATED BY ',' ENCLOSED BY '"' 
LINES TERMINATED BY '\n' 
IGNORE 1 LINES;

-- Load data into the Products table with the new budget column
LOAD DATA LOCAL INFILE 'C:/products.csv'
REPLACE INTO TABLE Products
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

-- Load data into the SalesOrders table
LOAD DATA LOCAL INFILE 'C:/sales order.csv'
REPLACE INTO TABLE ordersales
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;
