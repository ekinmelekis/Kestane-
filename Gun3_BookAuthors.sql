CREATE TABLE BookAuthors (
    BookID INT NOT NULL,
    AuthorID INT NOT NULL,

    CONSTRAINT PK_BookAuthors
    PRIMARY KEY (BookID, AuthorID),

    CONSTRAINT FK_BookAuthors_Books
    FOREIGN KEY (BoOKID) REFERENCES Books(BookID),

    CONSTRAINT FK_BookAuthors_Authors
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);