CREATE PROCEDURE usp_insertpublisher
    @PublisherName NVARCHAR(100),
    @City NVARCHAR(50) = NULL,
    @Country NVARCHAR(50) = NULL
AS
BEGIN
    INSERT INTO Publishers (PublisherName, City, Country)
    VALUES (@PublisherName, @City, @Country);
END
GO

SELECT name
FROM sys.procedures
WHERE name = 'usp_insertpublisher';

GO

CREATE PROCEDURE usp_getallpublishers
AS
BEGIN
    SELECT *
    FROM Publishers;
END
GO

SELECT name
FROM sys.procedures
WHERE name = 'usp_getallpublishers';

GO

CREATE PROCEDURE usp_updatepublisher
    @PublisherID INT,
    @PublisherName NVARCHAR(100),
    @City NVARCHAR(50) = NULL,
    @Country NVARCHAR(50) = NULL
AS
BEGIN
    UPDATE Publishers
    SET PublisherName = @PublisherName,
        City = @City,
        Country = @Country
    WHERE PublisherID = @PublisherID;
END
GO

SELECT name
FROM sys.procedures
WHERE name = 'usp_updatepublisher';

GO

CREATE PROCEDURE usp_deletepublisher
    @PublisherID INT
AS
BEGIN
    DELETE FROM Publishers
    WHERE PublisherID = @PublisherID;
END
GO

SELECT name
FROM sys.procedures
WHERE name = 'usp_deletepublisher';

EXEC sp_help 'Readers';

SELECT COLUMN_NAME, DATA_TYPE, CHARACTER_MAXIMUM_LENGTH, IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Readers'
ORDER BY ORDINAL_POSITION;

SELECT COLUMNPROPERTY(OBJECT_ID('dbo.Readers'), 'ReaderID', 'IsIdentity') AS IsIdentity;

GO

CREATE PROCEDURE usp_insertreader
    @FirstName NVARCHAR(50),
    @LastName NVARCHAR(50),
    @Email NVARCHAR(100)
AS
BEGIN
    INSERT INTO Readers (FirstName, LastName, Email)
    VALUES (@FirstName, @LastName, @Email);
END
GO

SELECT name
FROM sys.procedures
WHERE name = 'usp_insertreader';

GO

CREATE PROCEDURE usp_getallreaders
AS
BEGIN
    SELECT *
    FROM Readers;
END
GO

SELECT name
FROM sys.procedures
WHERE name = 'usp_getallreaders';

GO

CREATE PROCEDURE usp_updatereader
    @ReaderID INT,
    @FirstName NVARCHAR(50),
    @LastName NVARCHAR(50),
    @Email NVARCHAR(100)
AS
BEGIN
    UPDATE Readers
    SET FirstName = @FirstName,
        LastName = @LastName,
        Email = @Email
    WHERE ReaderID = @ReaderID;
END
GO

SELECT name
FROM sys.procedures
WHERE name = 'usp_updatereader';

GO

CREATE PROCEDURE usp_deletereader
    @ReaderID INT
AS
BEGIN
    DELETE FROM Readers
    WHERE ReaderID = @ReaderID;
END
GO

SELECT name
FROM sys.procedures
WHERE name = 'usp_deletereader';

EXEC sp_help 'ReadingClubs';

SELECT COLUMNPROPERTY(OBJECT_ID('dbo.ReadingClubs'), 'ClubID', 'IsIdentity') AS IsIdentity;

GO

CREATE PROCEDURE usp_insertreadingclub
    @ClubName NVARCHAR(200),
    @Description NVARCHAR(1000) = NULL,
    @CreatedDate DATE = NULL
AS
BEGIN
    INSERT INTO ReadingClubs (ClubName, Description, CreatedDate)
    VALUES (@ClubName, @Description, @CreatedDate);
END
GO

SELECT name
FROM sys.procedures
WHERE name = 'usp_insertreadingclub';

GO

CREATE PROCEDURE usp_getallreadingclubs
AS
BEGIN
    SELECT *
    FROM ReadingClubs;
END
GO

SELECT name
FROM sys.procedures
WHERE name = 'usp_getallreadingclubs';

GO

CREATE PROCEDURE usp_updatereadingclub
    @ClubID INT,
    @ClubName NVARCHAR(200),
    @Description NVARCHAR(1000) = NULL,
    @CreatedDate DATE = NULL
AS
BEGIN
    UPDATE ReadingClubs
    SET ClubName = @ClubName,
        Description = @Description,
        CreatedDate = @CreatedDate
    WHERE ClubID = @ClubID;
END
GO

SELECT name
FROM sys.procedures
WHERE name = 'usp_updatereadingclub';

GO

CREATE PROCEDURE usp_deletereadingclub
    @ClubID INT
AS
BEGIN
    DELETE FROM ReadingClubs
    WHERE ClubID = @ClubID;
END
GO

SELECT name
FROM sys.procedures
WHERE name = 'usp_deletereadingclub';

EXEC sp_help 'ClubMembers';

SELECT 
    name AS SutunAdi,
    is_identity AS OtomatikArtis
FROM sys.columns
WHERE object_id = OBJECT_ID('ClubMembers');

EXEC sp_help 'ClubMembers';

GO

CREATE PROCEDURE usp_insertclubmember
    @ClubID INT,
    @ReaderID INT,
    @JoinDate DATE
AS
BEGIN
    INSERT INTO ClubMembers (ClubID, ReaderID, JoinDate)
    VALUES (@ClubID, @ReaderID, @JoinDate);
END
GO

CREATE PROCEDURE usp_getallclubmembers
AS
BEGIN
    SELECT *
    FROM ClubMembers;
END
GO

SELECT name
FROM sys.procedures
WHERE name IN (
    'usp_insertclubmember',
    'usp_getallclubmembers'
);

GO

CREATE PROCEDURE usp_updateclubmember
    @ClubMemberID INT,
    @ClubID INT,
    @ReaderID INT,
    @JoinDate DATE
AS
BEGIN
    UPDATE ClubMembers
    SET ClubID = @ClubID,
        ReaderID = @ReaderID,
        JoinDate = @JoinDate
    WHERE ClubMemberID = @ClubMemberID;
END

GO
CREATE PROCEDURE usp_deleteclubmember
    @ClubMemberID INT
AS
BEGIN
    DELETE FROM ClubMembers
    WHERE ClubMemberID = @ClubMemberID;
END
GO

sp_help 'ClubMeetings';

GO
SELECT name, is_identity
FROM sys.columns
WHERE object_id = OBJECT_ID('ClubMeetings');

GO
CREATE PROCEDURE usp_insertclubmeeting
    @ClubID INT,
    @MeetingDate DATE,
    @MeetingLocation NVARCHAR(200),
    @MeetingDescription NVARCHAR(1000)
AS
BEGIN
    INSERT INTO ClubMeetings (ClubID, MeetingDate, MeetingLocation, MeetingDescription)
    VALUES (@ClubID, @MeetingDate, @MeetingLocation, @MeetingDescription);
END
GO

GO
CREATE PROCEDURE usp_getallclubmeetings
AS
BEGIN
    SELECT * FROM ClubMeetings;
END
GO

GO
CREATE PROCEDURE usp_updateclubmeeting
    @MeetingID INT,
    @ClubID INT,
    @MeetingDate DATE,
    @MeetingLocation NVARCHAR(200),
    @MeetingDescription NVARCHAR(1000)
AS
BEGIN
    UPDATE ClubMeetings
    SET ClubID = @ClubID,
        MeetingDate = @MeetingDate,
        MeetingLocation = @MeetingLocation,
        MeetingDescription = @MeetingDescription
    WHERE MeetingID = @MeetingID;
END
GO

GO
CREATE PROCEDURE usp_deleteclubmeeting
    @MeetingID INT
AS
BEGIN
    DELETE FROM ClubMeetings
    WHERE MeetingID = @MeetingID;
END
GO

GO
sp_help 'Borrowings';

GO
SELECT name, is_identity
FROM sys.columns
WHERE object_id = OBJECT_ID('Borrowings');

GO
CREATE PROCEDURE usp_insertborrowing
    @ReaderID INT,
    @BookID INT,
    @BorrowDate DATE,
    @DueDate DATE,
    @ReturnDate DATE = NULL
AS
BEGIN
    INSERT INTO Borrowings (ReaderID, BookID, BorrowDate, DueDate, ReturnDate)
    VALUES (@ReaderID, @BookID, @BorrowDate, @DueDate, @ReturnDate);
END
GO

GO
CREATE PROCEDURE usp_getallborrowings
AS
BEGIN
    SELECT * FROM Borrowings;
END
GO

GO
CREATE PROCEDURE usp_updateborrowing
    @BorrowingID INT,
    @ReaderID INT,
    @BookID INT,
    @BorrowDate DATE,
    @DueDate DATE,
    @ReturnDate DATE = NULL
AS
BEGIN
    UPDATE Borrowings
    SET ReaderID = @ReaderID,
        BookID = @BookID,
        BorrowDate = @BorrowDate,
        DueDate = @DueDate,
        ReturnDate = @ReturnDate
    WHERE BorrowingID = @BorrowingID;
END
GO

GO
CREATE PROCEDURE usp_deleteborrowing
    @BorrowingID INT
AS
BEGIN
    DELETE FROM Borrowings
    WHERE BorrowingID = @BorrowingID;
END
GO

GO
sp_help 'Reviews';

GO
SELECT name, is_identity
FROM sys.columns
WHERE object_id = OBJECT_ID('Reviews');

GO
CREATE PROCEDURE usp_insertreview
    @ReaderID INT,
    @BookID INT,
    @Rating INT,
    @ReviewText NVARCHAR(MAX),
    @ReviewDate DATE
AS
BEGIN
    INSERT INTO Reviews (ReaderID, BookID, Rating, ReviewText, ReviewDate)
    VALUES (@ReaderID, @BookID, @Rating, @ReviewText, @ReviewDate);
END
GO

GO
CREATE PROCEDURE usp_getallreviews
AS
BEGIN
    SELECT * FROM Reviews;
END
GO

GO
CREATE PROCEDURE usp_updatereview
    @ReviewID INT,
    @ReaderID INT,
    @BookID INT,
    @Rating INT,
    @ReviewText NVARCHAR(MAX),
    @ReviewDate DATE
AS
BEGIN
    UPDATE Reviews
    SET ReaderID = @ReaderID,
        BookID = @BookID,
        Rating = @Rating,
        ReviewText = @ReviewText,
        ReviewDate = @ReviewDate
    WHERE ReviewID = @ReviewID;
END
GO

GO
CREATE PROCEDURE usp_deletereview
    @ReviewID INT
AS
BEGIN
    DELETE FROM Reviews
    WHERE ReviewID = @ReviewID;
END
GO

GO
sp_help 'BookAuthors';

GO
EXEC sp_helpindex 'BookAuthors';

GO
CREATE PROCEDURE usp_insertbookauthor
    @BookID INT,
    @AuthorID INT
AS
BEGIN
    INSERT INTO BookAuthors (BookID, AuthorID)
    VALUES (@BookID, @AuthorID);
END
GO

GO
CREATE PROCEDURE usp_getallbookauthors
AS
BEGIN
    SELECT * FROM BookAuthors;
END
GO

GO
CREATE PROCEDURE usp_updatebookauthor
    @OldBookID INT,
    @OldAuthorID INT,
    @NewBookID INT,
    @NewAuthorID INT
AS
BEGIN
    UPDATE BookAuthors
    SET BookID = @NewBookID,
        AuthorID = @NewAuthorID
    WHERE BookID = @OldBookID
      AND AuthorID = @OldAuthorID;
END
GO

GO
CREATE PROCEDURE usp_deletebookauthor
    @BookID INT,
    @AuthorID INT
AS
BEGIN
    DELETE FROM BookAuthors
    WHERE BookID = @BookID
      AND AuthorID = @AuthorID;
END
GO