USE TMS_DB_ONE;
GO

CREATE OR ALTER FUNCTION dbo.fn_GetLearnerAge (@Learner_ID INT)
RETURNS INT
AS
BEGIN
    DECLARE @Age INT;
    SELECT @Age = Age FROM dbo.Learner WHERE Learner_ID = @Learner_ID;
    RETURN @Age;
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_GetLearnerAttendance (@Learner_ID INT)
RETURNS TABLE
AS
RETURN
(
    SELECT l.Learner_ID, l.Learner_Name,
           COUNT(a.Attendance_ID) AS TotalRecords,
           SUM(CASE WHEN a.Status = 'Present' THEN 1 ELSE 0 END) AS PresentCount,
           SUM(CASE WHEN a.Status = 'Absent' THEN 1 ELSE 0 END) AS AbsentCount
    FROM dbo.Learner l
    LEFT JOIN dbo.Enrollment e ON l.Learner_ID = e.Learner_ID
    LEFT JOIN dbo.Attendance a ON e.Enrollment_ID = a.Enrollment_ID
    WHERE l.Learner_ID = @Learner_ID
    GROUP BY l.Learner_ID, l.Learner_Name
);
GO

SELECT dbo.fn_GetLearnerAge(101) AS LearnerAge;
SELECT * FROM dbo.fn_GetLearnerAttendance(101);
GO
