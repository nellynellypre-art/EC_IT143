CREATE FUNCTION dbo.fn_GetFirstName (@FullName VARCHAR(255))
RETURNS VARCHAR(255)
AS
BEGIN
    DECLARE @Result VARCHAR(255);

    SET @Result = LEFT(@FullName, CHARINDEX(' ', @FullName + ' ') - 1);

    RETURN @Result;
END;
