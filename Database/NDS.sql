CREATE DATABASE AirQuality_NDS;
GO

USE AirQuality_NDS;
GO

CREATE TABLE STATE (
	StateSK INT NOT NULL IDENTITY(1,1),
	StateID VARCHAR(10),
	StateCode INT,       
    StateName VARCHAR(255),
	CreatedTime DATETIME,
	UpdatedTime DATETIME,
	SourceID INT,
	CONSTRAINT PK_STATE
	PRIMARY KEY (StateSK)
);
GO

 CREATE TABLE COUNTY (
	CountySK INT NOT NULL IDENTITY(1,1),
    CountyCode INT,        
    CountyName VARCHAR(255),
	CountyNameAscii VARCHAR(255),
    CountyFull VARCHAR(255),
    CountyFips INT,           
    Latitude FLOAT,               -- Vĩ độ        
    Longtitud FLOAT,               -- Kinh độ   
    Population INT,
	CreatedTime DATETIME,
	UpdatedTime DATETIME,
	StateSK INT,
	SourceID INT,
	CONSTRAINT PK_COUNTY
	PRIMARY KEY (CountySK),
	CONSTRAINT FK_COUNTY_STATE
	FOREIGN KEY (StateSK)
	REFERENCES STATE(StateSK)  
);
GO

CREATE TABLE AQICATEGORY (
	CategorySK INT NOT NULL IDENTITY(1,1),
	LevelsOfConcern VARCHAR(100),
	Description VARCHAR(200),
	MinValuesOfIndex INT,
	MaxValuesOfIndex INT,
	DailyAQIColor VARCHAR(10),
	CreatedTime DATETIME,
	UpdatedTime DATETIME,
	SourceID INT,
	CONSTRAINT PK_AQICATEGORY
	PRIMARY KEY (CategorySK)
);
GO

CREATE TABLE DEFININGPARAM (
	DefParamSK INT NOT NULL IDENTITY(1,1),
	ParamName VARCHAR(100),
	CreatedTime DATETIME,
	UpdatedTime DATETIME,
	SourceID INT,
	CONSTRAINT PK_DEFININGPARAM
	PRIMARY KEY (DefParamSK)
);
GO

 CREATE TABLE AQI (
	AQIEntrySK INT NOT NULL IDENTITY(1,1),               
    Date DATE,             
    CategorySK INT,   
	AQI INT,    
    DefParamSK INT,
    DefiningSite VARCHAR(50),
    NumberOfSitesReporting INT,
    CreatedTime DATETIME,   
    UpdatedTime DATETIME, 
	CountySK INT,
	SourceID INT,
	CONSTRAINT PK_AQI
	PRIMARY KEY (AQIEntrySK),
	CONSTRAINT FK_AQI_COUNTY
	FOREIGN KEY (CountySK)
	REFERENCES COUNTY(CountySK),
	CONSTRAINT FK_AQI_AQICATEGORY
	FOREIGN KEY (CategorySK)
	REFERENCES AQICATEGORY(CategorySK),
	CONSTRAINT FK_AQI_DEFININGPARAM
	FOREIGN KEY (DefParamSK)
	REFERENCES DEFININGPARAM(DefParamSK)
);
GO

-- Insert data 
INSERT INTO AQICATEGORY (LevelsOfConcern, Description, MinValuesOfIndex, MaxValuesOfIndex, DailyAQIColor, CreatedTime, UpdatedTime)
VALUES ('Good', 'Air quality is satisfactory, and air pollution poses little or no risk.', 0, 50, 'Green', '2003-01-01', '2003-01-01');
INSERT INTO AQICATEGORY (LevelsOfConcern, Description, MinValuesOfIndex, MaxValuesOfIndex, DailyAQIColor, CreatedTime, UpdatedTime)
VALUES ('Moderate', 'Air quality is acceptable. However, there may be a risk for some people, particularly those who are unusually sensitive to air pollution.', 51, 100, 'Yellow', '2003-01-01', '2003-01-01');
INSERT INTO AQICATEGORY (LevelsOfConcern, Description, MinValuesOfIndex, MaxValuesOfIndex, DailyAQIColor, CreatedTime, UpdatedTime)
VALUES ('Unhealthy for Sensitive Groups', 'Members of sensitive groups may experience health effects. The general public is less likely to be affected.', 101, 150, 'Orange', '2003-01-01', '2003-01-01');
INSERT INTO AQICATEGORY (LevelsOfConcern, Description, MinValuesOfIndex, MaxValuesOfIndex, DailyAQIColor, CreatedTime, UpdatedTime)
VALUES ('Unhealthy', 'Some members of the general public may experience health effects; members of sensitive groups may experience more serious health effects.', 151, 200, 'Red', '2003-01-01', '2003-01-01');
INSERT INTO AQICATEGORY (LevelsOfConcern, Description, MinValuesOfIndex, MaxValuesOfIndex, DailyAQIColor, CreatedTime, UpdatedTime)
VALUES ('Very Unhealthy', 'Health alert: The risk of health effects is increased for everyone.', 201, 300, 'Purple', '2003-01-01', '2003-01-01');
INSERT INTO AQICATEGORY (LevelsOfConcern, Description, MinValuesOfIndex, MaxValuesOfIndex, DailyAQIColor, CreatedTime, UpdatedTime)
VALUES ('Hazardous', 'Health warning of emergency conditions: everyone is more likely to be affected.', 301, NULL, 'Maroon', '2003-01-01', '2003-01-01');
GO
