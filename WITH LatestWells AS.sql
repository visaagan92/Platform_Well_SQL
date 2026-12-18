WITH LatestWells AS
( SELECT Id, PlatformId, PlatformName, UniqueName, Latitude, Longitude, CreatedAt, UpdatedAt, ROW_NUMBER() 
OVER
        (
            PARTITION BY PlatformId
            ORDER BY UpdatedAt DESC, Id DESC
        ) AS RowNum

    FROM Wells
)

SELECT Id, PlatformId, PlatformName, UniqueName, Latitude, Longitude, CreatedAt, UpdatedAt
FROM LatestWells WHERE RowNum = 1 ORDER BY PlatformId;