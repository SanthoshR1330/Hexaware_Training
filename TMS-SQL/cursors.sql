USE TMS_DB_ONE;
GO

-- Cursor example: process learners one by one and print a simple message.
DECLARE @Learner_ID INT;
DECLARE @Learner_Name VARCHAR(100);

DECLARE learner_cursor CURSOR LOCAL FAST_FORWARD FOR
    SELECT Learner_ID, Learner_Name
    FROM dbo.Learner
    ORDER BY Learner_ID;

OPEN learner_cursor;

FETCH NEXT FROM learner_cursor INTO @Learner_ID, @Learner_Name;

WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT CONCAT('Learner ID: ', @Learner_ID, ' | Learner Name: ', @Learner_Name);
    FETCH NEXT FROM learner_cursor INTO @Learner_ID, @Learner_Name;
END;

CLOSE learner_cursor;
DEALLOCATE learner_cursor;
GO
