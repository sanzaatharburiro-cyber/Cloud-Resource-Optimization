-- ==========================================
-- CLOUD RESOURCE OPTIMIZATION SYSTEM
-- DATABASE CREATION
-- ==========================================

-- STEP 1: CREATE DATABASE

CREATE DATABASE IF NOT EXISTS Cloud_Resource_Optimization;

USE Cloud_Resource_Optimization;


-- ==========================================
-- STEP 2: CREATE USERS TABLE
-- ==========================================

CREATE TABLE Users (
    UserID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    PasswordHash VARCHAR(255) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- ==========================================
-- STEP 3: CREATE CLOUD_RESOURCES TABLE
-- ==========================================

CREATE TABLE Cloud_Resources (
    ResourceID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL,
    ResourceName VARCHAR(100) NOT NULL,
    ResourceType VARCHAR(50) NOT NULL,
    Provider VARCHAR(50) NOT NULL,
    Region VARCHAR(80) NOT NULL,
    CPU_Usage DECIMAL(5,2) DEFAULT 0,
    RAM_Usage DECIMAL(5,2) DEFAULT 0,
    Storage_Usage DECIMAL(7,2) DEFAULT 0,
    MonthlyCost DECIMAL(10,2) DEFAULT 0,
    ResourceStatus VARCHAR(20) DEFAULT 'Active',
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT FK_CloudResources_Users
    FOREIGN KEY (UserID)
    REFERENCES Users(UserID),

    CONSTRAINT CHK_CPU
    CHECK (CPU_Usage BETWEEN 0 AND 100),

    CONSTRAINT CHK_RAM
    CHECK (RAM_Usage BETWEEN 0 AND 100),

    CONSTRAINT CHK_MonthlyCost
    CHECK (MonthlyCost >= 0)
);


-- ==========================================
-- STEP 4: CREATE RESOURCE_USAGE TABLE
-- ==========================================

CREATE TABLE Resource_Usage (
    UsageID INT AUTO_INCREMENT PRIMARY KEY,
    ResourceID INT NOT NULL,
    CPU_Usage DECIMAL(5,2) NOT NULL,
    RAM_Usage DECIMAL(5,2) NOT NULL,
    Storage_Usage DECIMAL(7,2) NOT NULL,
    RecordedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT FK_Usage_Resource
    FOREIGN KEY (ResourceID)
    REFERENCES Cloud_Resources(ResourceID),

    CONSTRAINT CHK_Usage_CPU
    CHECK (CPU_Usage BETWEEN 0 AND 100),

    CONSTRAINT CHK_Usage_RAM
    CHECK (RAM_Usage BETWEEN 0 AND 100)
);


-- ==========================================
-- STEP 5: CREATE RECOMMENDATIONS TABLE
-- ==========================================

CREATE TABLE Recommendations (
    RecommendationID INT AUTO_INCREMENT PRIMARY KEY,
    ResourceID INT NOT NULL,
    RecommendationText VARCHAR(500) NOT NULL,
    Reason VARCHAR(500),
    Status VARCHAR(30) DEFAULT 'Pending',
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT FK_Recommendations_Resource
    FOREIGN KEY (ResourceID)
    REFERENCES Cloud_Resources(ResourceID)
);


-- ==========================================
-- STEP 6: CREATE COST_RECORDS TABLE
-- ==========================================

CREATE TABLE Cost_Records (
    CostID INT AUTO_INCREMENT PRIMARY KEY,
    ResourceID INT NOT NULL,
    CostAmount DECIMAL(10,2) NOT NULL,
    BillingMonth DATE NOT NULL,
    Description VARCHAR(255),
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT FK_Cost_Resource
    FOREIGN KEY (ResourceID)
    REFERENCES Cloud_Resources(ResourceID),

    CONSTRAINT CHK_CostAmount
    CHECK (CostAmount >= 0)
);


-- ==========================================
-- STEP 7: CREATE ALERTS TABLE
-- ==========================================

CREATE TABLE Alerts (
    AlertID INT AUTO_INCREMENT PRIMARY KEY,
    ResourceID INT NOT NULL,
    AlertType VARCHAR(50) NOT NULL,
    Message VARCHAR(500) NOT NULL,
    Severity VARCHAR(20) DEFAULT 'Medium',
    AlertStatus VARCHAR(20) DEFAULT 'Open',
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT FK_Alerts_Resource
    FOREIGN KEY (ResourceID)
    REFERENCES Cloud_Resources(ResourceID)
);


-- ==========================================
-- STEP 8: ADD is_resolved COLUMN LAST
-- ==========================================

ALTER TABLE Recommendations
ADD COLUMN is_resolved BOOLEAN NOT NULL DEFAULT FALSE;


-- ==========================================
-- STEP 9: VERIFY DATABASE
-- ==========================================

SHOW DATABASES;

USE Cloud_Resource_Optimization;

SHOW TABLES;

DESCRIBE Users;
DESCRIBE Cloud_Resources;
DESCRIBE Resource_Usage;
DESCRIBE Recommendations;
DESCRIBE Cost_Records;
DESCRIBE Alerts;