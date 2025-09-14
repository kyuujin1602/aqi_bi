create database AirQuality_DDS
go

use AirQuality_DDS
go

create table DateDimension 
(
	DateSK INT NOT NULL IDENTITY(1,1),
	Day INT,
	Month INT,
	Quater INT,
	Year INT, 
	DayLightSaving INT,
	CreatedDate DATETIME,
	UpdatedDate DATETIME,
	SourceID INT
	CONSTRAINT PK_DateDim
	PRIMARY KEY (DateSK)
);
go

create table DefiningParaDim
(
	DefParamSK INT,
	ParamName VARCHAR(100),
	CreatedTime DATETIME,
	UpdatedTime DATETIME,
	SourceID INT,
	CONSTRAINT PK_DefiningParaDim
	PRIMARY KEY (DefParamSK)
);
go

create table StateDimension
(
	StateSK	INT,
	StateName VARCHAR(255),
	StateID VARCHAR(10),
	CreatedTime DATETIME,
	UpdatedTime DATETIME,
	SourceID INT,
	CONSTRAINT PK_StateDim
	PRIMARY KEY (StateSK)
);
go

create table CountyDimension
(
	CountySK INT,
    CountyCode INT,        
    CountyName VARCHAR(255),
	CountyNameAscii VARCHAR(255),
    CountyFull VARCHAR(255),
    CountyFips INT,           
    Latitude FLOAT,                   
    Longtitud FLOAT,                
    Population INT,
	CreatedTime DATETIME,
	UpdatedTime DATETIME,
	StateSK INT,
	SourceID INT,
	CONSTRAINT PK_CountyDim
	PRIMARY KEY (CountySK),
	CONSTRAINT FK_CountyDim_StateDim
	FOREIGN KEY (StateSK)
	REFERENCES StateDimension(StateSK)
);
go

create table AQICategoryDim
(
	CategorySK INT,
	LevelsOfConcern VARCHAR(100),
	Description VARCHAR(200),
	MinValuesOfIndex INT,
	MaxValuesOfIndex INT,
	DailyAQIColor VARCHAR(10),
	CreatedTime DATETIME,
	UpdatedTime DATETIME,
	SourceID INT,
	CONSTRAINT PK_AQICategoryDim
	PRIMARY KEY (CategorySK)
);
go

create table AQIFactTable
(
	AQISK INT NOT NULL IDENTITY(1,1),
	DateSK INT,
	CountySK INT,
	CategorySK INT,
	DefParamSK INT,
	AQI INT, 
	CreatedDate DATETIME, 
	UpdatedDate DATETIME,
	SourceID INT,
	CONSTRAINT PK_AQIFactTable
	PRIMARY KEY (AQISK),
	CONSTRAINT FK_AQI_DateDim
	FOREIGN KEY (DateSK)
	REFERENCES DateDimension(DateSK),
	CONSTRAINT FK_AQI_CountyDim
	FOREIGN KEY (CountySK)
	REFERENCES CountyDimension(CountySK),
	CONSTRAINT FK_AQI_CategoryDim
	FOREIGN KEY (CategorySK)
	REFERENCES AQICategoryDim(CategorySK),
	CONSTRAINT FK_AQI_DefParamDim
	FOREIGN KEY (DefParamSK)
	REFERENCES DefiningParaDim(DefParamSK)
);
go

-- Procedure tạo dữ liệu bảng DateDimension
CREATE OR ALTER PROCEDURE PopulateDateDimension
AS
BEGIN
    INSERT INTO DateDimension (Day, Month, Quater, Year, DayLightSaving)
    SELECT 
        DAY(Date) AS Day,
        MONTH(Date) AS Month,
        CASE 
            WHEN MONTH(Date) IN (1, 2, 3) THEN 1
            WHEN MONTH(Date) IN (4, 5, 6) THEN 2
            WHEN MONTH(Date) IN (7, 8, 9) THEN 3
            ELSE 4
        END AS Quater,
        YEAR(Date) AS Year,
        CASE 
            WHEN Date BETWEEN '2023-03-12' AND '2023-11-05' THEN 1
            ELSE 0
        END AS DayLightSaving
    FROM 
        (SELECT DISTINCT Date FROM AirQuality_NDS.dbo.AQI) AQI
    ORDER BY 
        Date ASC; 
END;


-- Thực thi procedure
EXEC PopulateDateDimension;

--select * from DateDimension




