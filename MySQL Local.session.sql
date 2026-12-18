USE WellManagementDB;

CREATE TABLE Wells (
    Id INT PRIMARY KEY,
    PlatformId INT NOT NULL,
    PlatformName NVARCHAR(100) NOT NULL,
    UniqueName NVARCHAR(100) NOT NULL,
    Latitude DECIMAL(18,8),
    Longitude DECIMAL(18,8),
    CreatedAt DATETIME,
    UpdatedAt DATETIME
);



