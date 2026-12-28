USE TMS_DB_ONE;
GO

CREATE OR ALTER PROCEDURE dbo.usp_GetLearnerDetails
    @Learner_ID INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM dbo.Learner WHERE Learner_ID = @Learner_ID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.usp_AddLearner
    @Learner_ID INT,
    @Learner_Name VARCHAR(100),
    @Email VARCHAR(150),
    @Age INT,
    @City VARCHAR(80) = 'Bangalore'
AS
BEGIN
    SET NOCOUNT ON;
    IF @Age < 18
        THROW 50001, 'Learner age must be 18 or above.', 1;

    INSERT INTO dbo.Learner (Learner_ID, Learner_Name, Email, Age, City)
    VALUES (@Learner_ID, @Learner_Name, @Email, @Age, @City);
END;
GO

CREATE OR ALTER PROCEDURE dbo.usp_UpdateCourseFee
    @Course_ID INT,
    @NewFee DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;
    IF @NewFee <= 0
        THROW 50002, 'Course fee must be greater than zero.', 1;

    UPDATE dbo.Course SET Fee = @NewFee WHERE Course_ID = @Course_ID;
    IF @@ROWCOUNT = 0
        THROW 50003, 'Course ID not found.', 1;
END;
GO

CREATE OR ALTER PROCEDURE dbo.usp_GetBatchLearners
    @Batch_ID INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT l.Learner_ID, l.Learner_Name, e.Enrollment_Date, e.Enrollment_Status
    FROM dbo.Enrollment e
    JOIN dbo.Learner l ON e.Learner_ID = l.Learner_ID
    WHERE e.Batch_ID = @Batch_ID
    ORDER BY l.Learner_Name;
END;
GO

EXEC dbo.usp_GetLearnerDetails @Learner_ID = 101;
EXEC dbo.usp_GetBatchLearners @Batch_ID = 401;
GO
