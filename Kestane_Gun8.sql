CREATE TRIGGER trg_Borrowings_CheckDates
ON Borrowings
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted
        WHERE DueDate < BorrowDate
    )
    BEGIN
        RAISERROR ('Iade tarihi odunc tarihinden once olamaz.', 16, 1);
        ROLLBACK TRANSACTION;
    END
END;

EXEC sp_helptext 'dbo.usp_insertborrowing';

EXEC usp_insertborrowing
    @ReaderID = 1,
    @BookID = 1,
    @BorrowDate = '2026-12-20',
    @DueDate = '2026-12-15';

GO

CREATE TRIGGER trg_Books_CheckPageCount
ON Books
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted
        WHERE PageCount <= 0
    )
    BEGIN
        RAISERROR ('Sayfa sayisi sifirdan buyuk olmalidir.', 16, 1);
        ROLLBACK TRANSACTION;
    END
END;

EXEC sp_helptext 'dbo.usp_insertbook';

EXEC usp_insertbook
    @Title = 'Test Kitabi',
    @PageCount = 0;

EXEC sp_helpindex 'dbo.Borrowings';

CREATE NONCLUSTERED INDEX IX_Borrowings_ReaderID
ON dbo.Borrowings (ReaderID);

CREATE NONCLUSTERED INDEX IX_Books_CategoryID
ON dbo.Books (CategoryID);

EXEC sp_helpindex 'dbo.Books';

EXEC sp_helpindex 'dbo.Borrowings';

SELECT name
FROM sys.triggers
WHERE name IN (
    'trg_Borrowings_CheckDates',
    'trg_Books_CheckPageCount'
);