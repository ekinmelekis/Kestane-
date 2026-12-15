INSERT INTO ReadingClubs (ClubName, Description, CreatedDate)
VALUES
(N'Kitap Kurtları', N'Kitap okumayi sevenler icin bir kulup.', GETDATE()),
(N'Ayraç', N'Edebiyat ve roman uzerine sohbet kulubu.', GETDATE()),
(N'Yeni Bir Sayfa', N'Farkli turlerde kitaplar kesfetme kulubu.', GETDATE());

INSERT INTO ClubMembers (ClubID, ReaderID, JoinDate)
VALUES
(1, 1, GETDATE()),
(1, 2, GETDATE()),
(2, 3, GETDATE()),
(2, 4, GETDATE()),
(3, 5, GETDATE());


INSERT INTO ClubMeetings
(ClubID, MeetingDate, MeetingLocation, MeetingDescription)
VALUES
(1, '2026-12-20', N'Yalova Kütüphanesi', N'Kitap Kurtları üyeleriyle kitap okuma ve değerlendirme toplantısı.'),
(2, '2026-12-25', N'Yalova Sahil', N'Ayraç üyeleriyle edebiyat ve kitap sohbeti.'),
(3, '2026-12-30', N'Yalova Kültür Merkezi', N'Yeni Bir Sayfa üyeleriyle yeni kitaplar keşfetme toplantısı.');


INSERT INTO Borrowings
(ReaderID, BookID, BorrowDate, DueDate, ReturnDate)
VALUES
(1, 1, '2026-12-01', '2026-12-15', NULL),
(2, 2, '2026-12-05', '2026-12-19', NULL),
(3, 3, '2026-12-10', '2026-12-24', NULL);


INSERT INTO Reviews
(ReaderID, BookID, Rating, ReviewText, ReviewDate)
VALUES
(1, 1, 5, N'Çok etkileyici bir kitap. Herkesin okumasını tavsiye ederim.', GETDATE()),
(2, 2, 5, N'Fantastik dünyası ve karakterleri çok güzeldi.', GETDATE()),
(3, 3, 4, N'Duygusal ve sürükleyici bir hikayeydi.', GETDATE());