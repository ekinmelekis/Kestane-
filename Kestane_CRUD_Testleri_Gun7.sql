USE Kestane;
GO

SELECT * FROM Authors;

SELECT * FROM Books;

SELECT * FROM Categories;

SELECT * FROM Publishers;

SELECT * FROM Readers;

SELECT * FROM ReadingClubs;

SELECT * FROM ClubMembers;

SELECT * FROM ClubMeetings;

SELECT * FROM Borrowings;

SELECT * FROM Reviews;

SELECT * FROM BookAuthors;

EXEC dbo.usp_insertbookauthor
    @BookID = 1,
    @AuthorID = 1;

EXEC sp_help 'dbo.usp_updatebookauthor';

EXEC dbo.usp_updatebookauthor
    @OldBookID = 1,
    @OldAuthorID = 1,
    @NewBookID = 2,
    @NewAuthorID = 1;

EXEC dbo.usp_getallbookauthors;

EXEC dbo.usp_deletebookauthor
    @BookID = 2,
    @AuthorID = 1;

EXEC dbo.usp_getallbookauthors;

EXEC sp_help 'dbo.usp_insertauthor';

EXEC dbo.usp_insertauthor
    @FirstName = 'Test',
    @LastName = 'Yazar',
    @BirthDate = '2000-01-01',
    @Country = 'Türkiye';

EXEC dbo.usp_getallauthors;

EXEC sp_help 'dbo.usp_updateauthor';

EXEC dbo.usp_updateauthor
    @AuthorID = 2002,
    @FirstName = 'Guncel',
    @LastName = 'Yazar',
    @BirthDate = '2000-01-01',
    @Country = 'Türkiye';

EXEC sp_help 'dbo.usp_deleteauthor';

EXEC dbo.usp_deleteauthor
    @AuthorID = 2002;

EXEC dbo.usp_getallauthors;

EXEC sp_help 'dbo.usp_insertbook';

SELECT * FROM Publishers;

SELECT * FROM Categories;

EXEC dbo.usp_insertbook
    @Title = 'Test Kitabi',
    @ISBN = '9789999999999',
    @PublicationYear = 2020,
    @PageCount = 150,
    @PublisherID = 1,
    @CategoryID = 1;

EXEC dbo.usp_getallbooks;

EXEC sp_help 'dbo.usp_updatebook';

SELECT * FROM Books
WHERE Title = 'Test Kitabi';

EXEC dbo.usp_updatebook
    @BookID = 2002,
    @Title = 'Guncellenmis Kitap',
    @ISBN = '9789999999999',
    @PublicationYear = 2021,
    @PageCount = 180,
    @PublisherID = 1,
    @CategoryID = 1;

EXEC sp_help 'dbo.usp_deletebook';

EXEC dbo.usp_deletebook
    @BookID = 2002;

EXEC dbo.usp_getallbooks;

EXEC sp_help 'dbo.usp_insertcategory';

EXEC dbo.usp_insertcategory
    @CategoryName = 'Test Kategori',
    @Description = 'CRUD testi icin eklenmistir';

EXEC dbo.usp_getallcategories;

EXEC sp_help 'dbo.usp_updatecategory';

SELECT * FROM Categories
WHERE CategoryName = 'Test Kategori';

EXEC dbo.usp_updatecategory
    @CategoryID = 2002,
    @CategoryName = 'Guncel Kategori',
    @Description = 'Guncelleme testi';

EXEC sp_help 'dbo.usp_deletecategory';

EXEC dbo.usp_deletecategory
    @CategoryID = 2002;

EXEC dbo.usp_getallcategories;

EXEC sp_help 'dbo.usp_insertpublisher';

EXEC dbo.usp_insertpublisher
    @PublisherName = 'Test Yayinevi',
    @City = 'Yalova',
    @Country = 'Türkiye';

EXEC dbo.usp_getallpublishers;

EXEC sp_help 'dbo.usp_updatepublisher';

SELECT * FROM Publishers
WHERE PublisherName = 'Test Yayinevi';

EXEC dbo.usp_updatepublisher
    @PublisherID = 2002,
    @PublisherName = 'Guncel Yayinevi',
    @City = 'Istanbul',
    @Country = 'Türkiye';

EXEC sp_help 'dbo.usp_deletepublisher';

EXEC dbo.usp_deletepublisher
    @PublisherID = 2002;

EXEC dbo.usp_getallpublishers;

EXEC sp_help 'dbo.usp_insertreader';

EXEC dbo.usp_insertreader
    @FirstName = 'Test',
    @LastName = 'Okuyucu',
    @Email = 'testokuyucu@example.com';

EXEC dbo.usp_getallreaders;

EXEC sp_help 'dbo.usp_updatereader';

SELECT * FROM Readers
WHERE Email = 'testokuyucu@example.com';

EXEC dbo.usp_updatereader
    @ReaderID = 2002,
    @FirstName = 'Guncel',
    @LastName = 'Okuyucu',
    @Email = 'testokuyucu@example.com';

EXEC sp_help 'dbo.usp_deletereader';

EXEC dbo.usp_deletereader
    @ReaderID = 2002;

EXEC dbo.usp_getallreaders;

EXEC sp_help 'dbo.usp_insertreadingclub';

EXEC dbo.usp_insertreadingclub
    @ClubName = 'Test Kulubu',
    @Description = 'CRUD testi icin eklenmistir',
    @CreatedDate = '2026-12-19';

EXEC dbo.usp_getallreadingclubs;

EXEC sp_help 'dbo.usp_updatereadingclub';

SELECT * FROM ReadingClubs
WHERE ClubName = 'Test Kulubu';

EXEC dbo.usp_updatereadingclub
    @ClubID = 2002,
    @ClubName = 'Guncel Kulup',
    @Description = 'Guncelleme testi',
    @CreatedDate = '2026-12-19';

EXEC sp_help 'dbo.usp_deletereadingclub';

EXEC dbo.usp_deletereadingclub
    @ClubID = 2002;

EXEC dbo.usp_getallreadingclubs;

EXEC sp_help 'dbo.usp_insertclubmember';

EXEC dbo.usp_insertclubmember
    @ClubID = 1,
    @ReaderID = 5,
    @JoinDate = '2026-12-19';

EXEC dbo.usp_getallclubmembers;

EXEC sp_help 'dbo.usp_updateclubmember';

EXEC dbo.usp_updateclubmember
    @ClubMemberID = 2002,
    @ClubID = 1,
    @ReaderID = 5,
    @JoinDate = '2026-12-18';

EXEC sp_help 'dbo.usp_deleteclubmember';

EXEC dbo.usp_deleteclubmember
    @ClubMemberID = 2002;

EXEC dbo.usp_getallclubmembers;

EXEC sp_help 'dbo.usp_insertclubmeeting';

EXEC dbo.usp_insertclubmeeting
    @ClubID = 1,
    @MeetingDate = '2026-12-20',
    @MeetingLocation = 'Yalova Test Salonu',
    @MeetingDescription = 'CRUD testi';

EXEC dbo.usp_getallclubmeetings;

EXEC sp_help 'dbo.usp_updateclubmeeting';

SELECT name
FROM sys.parameters
WHERE object_id = OBJECT_ID('dbo.usp_updateclubmeeting')
ORDER BY parameter_id;

SELECT * FROM ClubMeetings
WHERE MeetingLocation = 'Yalova Test Salonu';

EXEC dbo.usp_updateclubmeeting
    @MeetingID = 2002,
    @ClubID = 1,
    @MeetingDate = '2026-12-21',
    @MeetingLocation = 'Guncel Test Salonu',
    @MeetingDescription = 'Guncelleme testi';

EXEC sp_help 'dbo.usp_deleteclubmeeting';

EXEC dbo.usp_deleteclubmeeting
    @MeetingID = 2002;

EXEC dbo.usp_getallclubmeetings;

EXEC sp_help 'dbo.usp_insertborrowing';

SELECT * FROM Readers;

SELECT * FROM Books;

EXEC dbo.usp_getallborrowings;

EXEC dbo.usp_insertborrowing
    @ReaderID = 5,
    @BookID = 5,
    @BorrowDate = '2026-12-19',
    @DueDate = '2027-01-02',
    @ReturnDate = NULL;

EXEC dbo.usp_getallborrowings;

EXEC sp_help 'dbo.usp_updateborrowing';

EXEC dbo.usp_updateborrowing
    @BorrowingID = 2002,
    @ReaderID = 5,
    @BookID = 5,
    @BorrowDate = '2026-12-19',
    @DueDate = '2027-01-02',
    @ReturnDate = '2026-12-20';

EXEC dbo.usp_getallborrowings;

EXEC dbo.usp_deleteborrowing @BorrowingID = 2002;

EXEC dbo.usp_getallborrowings;

EXEC sp_help 'dbo.usp_insertreview';

EXEC dbo.usp_getallreviews;

EXEC dbo.usp_insertreview
    @ReaderID = 5,
    @BookID = 5,
    @Rating = 4,
    @ReviewText = N'Test yorumu',
    @ReviewDate = '2026-12-19';

EXEC dbo.usp_getallreviews;

EXEC sp_help 'dbo.usp_updatereview';

EXEC dbo.usp_updatereview
    @ReviewID = 2002,
    @ReaderID = 5,
    @BookID = 5,
    @Rating = 5,
    @ReviewText = N'Güncellenmiş test yorumu',
    @ReviewDate = '2026-12-19';

EXEC dbo.usp_getallreviews;

EXEC dbo.usp_deletereview @ReviewID = 2002;

EXEC dbo.usp_getallreviews;