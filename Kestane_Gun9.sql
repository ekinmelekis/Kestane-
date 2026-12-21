SELECT TOP 1
    B.Title,
    COUNT(BR.BookID) AS BorrowCount
FROM Books B
INNER JOIN Borrowings BR ON B.BookID = BR.BookID
GROUP BY B.BookID, B.Title
ORDER BY BorrowCount DESC;

SELECT TOP 1
    R.ReaderID,
    R.FirstName,
    R.LastName,
    COUNT(BR.BorrowingID) AS BorrowCount
FROM Readers R
INNER JOIN Borrowings BR ON R.ReaderID = BR.ReaderID
GROUP BY R.ReaderID, R.FirstName, R.LastName
ORDER BY BorrowCount DESC;

SELECT TOP 1
    B.Title,
    COUNT(BA.AuthorID) AS AuthorCount
FROM Books B
INNER JOIN BookAuthors BA ON B.BookID = BA.BookID
GROUP BY B.BookID, B.Title
ORDER BY AuthorCount DESC;

SELECT * FROM BookAuthors;

SELECT * FROM Reviews;

SELECT TOP 1
    B.Title,
    AVG(CAST(R.Rating AS DECIMAL(5,2))) AS AverageRating
FROM Books B
INNER JOIN Reviews R ON B.BookID = R.BookID
GROUP BY B.BookID, B.Title
ORDER BY AverageRating DESC;

SELECT * FROM Categories;

SELECT TOP 1
    C.CategoryName,
    COUNT(B.BookID) AS BookCount
FROM Categories C
INNER JOIN Books B ON C.CategoryID = B.CategoryID
GROUP BY C.CategoryID, C.CategoryName
ORDER BY BookCount DESC;

SELECT
    BR.BorrowingID,
    R.FirstName,
    R.LastName,
    B.Title,
    BR.DueDate
FROM Borrowings BR
INNER JOIN Readers R ON BR.ReaderID = R.ReaderID
INNER JOIN Books B ON BR.BookID = B.BookID
WHERE BR.DueDate < GETDATE()
AND BR.ReturnDate IS NULL;

GO

CREATE VIEW vw_BorrowingDetails AS
SELECT
    BR.BorrowingID,
    R.FirstName,
    R.LastName,
    B.Title,
    BR.BorrowDate,
    BR.DueDate,
    BR.ReturnDate
FROM Borrowings BR
INNER JOIN Readers R ON BR.ReaderID = R.ReaderID
INNER JOIN Books B ON BR.BookID = B.BookID;

GO

SELECT * FROM vw_BorrowingDetails;

SELECT BookID, Title FROM Books;

SELECT AuthorID, FirstName, LastName FROM Authors;

INSERT INTO BookAuthors (BookID, AuthorID)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);

SELECT
    B.Title,
    A.FirstName,
    A.LastName
FROM BookAuthors BA
INNER JOIN Books B ON BA.BookID = B.BookID
INNER JOIN Authors A ON BA.AuthorID = A.AuthorID;

GO

CREATE VIEW vw_BookAuthors AS
SELECT
    B.BookID,
    B.Title,
    A.FirstName,
    A.LastName
FROM BookAuthors BA
INNER JOIN Books B ON BA.BookID = B.BookID
INNER JOIN Authors A ON BA.AuthorID = A.AuthorID;

GO

SELECT * FROM vw_BookAuthors;

GO

CREATE VIEW vw_BookReviews AS
SELECT
    B.Title,
    R.Rating,
    R.ReviewText,
    R.ReviewDate
FROM Reviews R
INNER JOIN Books B ON R.BookID = B.BookID;

GO

SELECT * FROM vw_BookReviews;