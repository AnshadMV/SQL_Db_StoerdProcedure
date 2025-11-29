
CREATE PROCEDURE GetAllBookTitles
AS
BEGIN
    SELECT B_Name 
    FROM Books;
END;
GO

CREATE PROCEDURE GetBooksByAuthor
    @AuthorName NVARCHAR(50)
AS
BEGIN
    SELECT 
        b.B_Id,
        b.B_Name,
        a.AuthorName
    FROM Books b
    JOIN Author a ON a.AuthorId = b.B_Author
    WHERE a.AuthorName = @AuthorName;
END;
GO


CREATE FUNCTION CountBooksByAuthor(@AuthorName NVARCHAR(50))
RETURNS INT
AS
BEGIN
    DECLARE @BookCount INT;

    SELECT @BookCount = COUNT(*)
    FROM Books b
    JOIN Author a ON b.B_Author = a.AuthorId
    WHERE a.AuthorName = @AuthorName;

    RETURN @BookCount;
END;
GO


EXEC GetAllBookTitles;
EXEC GetBooksByAuthor 'ANAS';
SELECT dbo.CountBooksByAuthor('ANAS') AS No_Of_Books;

