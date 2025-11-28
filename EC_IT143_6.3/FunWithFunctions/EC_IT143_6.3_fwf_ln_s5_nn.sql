CREATE FUNCTION dbo.fn_GetLastName (@FullName VARCHAR(255))
RETURNS VARCHAR(255)
AS
BEGIN
    DECLARE @Result VARCHAR(255);

    SET @Result = RIGHT(@FullName, LEN(@FullName) - CHARINDEX(' ', @FullName));

    RETURN @Result;
END;
