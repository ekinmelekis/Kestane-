CREATE TABLE ClubMeetings
(
    MeetingID INT IDENTITY(1,1) PRIMARY KEY,
    ClubID INT NOT NULL,
    MeetingDate DATE NOT NULL,
    MeetingLocation NVARCHAR(150),
    MeetingDescription NVARCHAR(500),

    CONSTRAINT FK_ClubMeetings_ReadingClubs
    FOREIGN KEY (ClubID)
    REFERENCES ReadingClubs(ClubID)
);

SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'ClubMeetings';

SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Readers';

SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Books';

CREATE TABLE Borrowings
(
    BorrowingID INT IDENTITY(1,1) PRIMARY KEY,
    ReaderID INT NOT NULL,
    BookID INT NOT NULL,
    BorrowDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReturnDate DATE NULL,

    CONSTRAINT FK_Borrowings_Readers
    FOREIGN KEY (ReaderID)
    REFERENCES Readers(ReaderID),

    CONSTRAINT FK_Borrowings_Books
    FOREIGN KEY (BookID)
    REFERENCES Books(BookID)
);

CREATE TABLE Reviews
(
    ReviewID INT IDENTITY(1,1) PRIMARY KEY,
    ReaderID INT NOT NULL,
    BookID INT NOT NULL,
    Rating INT NOT NULL,
    ReviewText NVARCHAR(1000),
    ReviewDate DATE NOT NULL,

    CONSTRAINT FK_Reviews_Readers
    FOREIGN KEY (ReaderID)
    REFERENCES Readers(ReaderID),

    CONSTRAINT FK_Reviews_Books
    FOREIGN KEY (BookID)
    REFERENCES Books(BookID),

    CONSTRAINT CK_Reviews_Rating
    CHECK (Rating BETWEEN 1 AND 5)
);

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

SELECT
    OBJECT_NAME(parent_object_id) AS TableName,
    name AS ForeignKeyName,
    OBJECT_NAME(referenced_object_id) AS ReferencedTable
FROM sys.foreign_keys
ORDER BY TableName;