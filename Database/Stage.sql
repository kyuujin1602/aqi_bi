CREATE DATABASE AirQuality_Stage;
GO

USE AirQuality_Stage;
GO

CREATE TABLE Geography (
    county VARCHAR(255),
    county_ascii VARCHAR(255),
    county_full VARCHAR(255),
    county_fips INT,
    state_id VARCHAR(10),
    state_name VARCHAR(255),
    lat FLOAT,
    lng FLOAT,
    population INT
);
GO

CREATE TABLE AirQualityData (
	StateName VARCHAR(255),
	CountyName VARCHAR(255),
	StateCode INT,
    CountyCode INT,
    Date DATE,
    AQI INT,
    Category VARCHAR(100),
    DefiningParameter VARCHAR(10),
    DefiningSite VARCHAR(50),
    NumberOfSiteRep INT,
    Created DATETIME,
    LastUpdated DATETIME
);
GO

