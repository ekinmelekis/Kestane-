CREATE TABLE ReadingClubs (
    ClubID INT IDENTITY(1,1) PRIMARY KEY,
    ClubName NVARCHAR(100) NOT NULL,
    Description NVARCHAR(500),
    CreatedDate DATE DEFAULT GETDATE()
);