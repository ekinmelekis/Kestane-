CREATE TABLE ClubMembers (
    ClubMemberID INT IDENTITY(1,1) PRIMARY KEY,
    ClubID INT NOT NULL,
    ReaderID INT NOT NULL,
    JoinDate DATE DEFAULT GETDATE(),

    CONSTRAINT FK_ClubMembers_ReadingClubs
    FOREIGN KEY (ClubID) REFERENCES ReadingClubs(ClubID),

    CONSTRAINT FK_ClubMembers_Readers
    FOREIGN KEY (ReaderID) REFERENCES Readers(ReaderID),

    CONSTRAINT UQ_ClubMembers
    UNIQUE (ClubID, ReaderID)
);