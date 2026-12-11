USE Kestane;
GO

SELECT DB_NAME() AS AktifVeritabani;
GO

CREATE TABLE Readers (
    ReaderID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    Phone NVARCHAR(20),
    JoinDate DATE DEFAULT GETDATE()
);

CREATE TABLE Books (
    BookID INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(150) NOT NULL,
    ISBN NVARCHAR(20) UNIQUE,
    PublicationYear INT,
    PageCount INT,s
    PublisherID INT,
    CategoryID INT
);