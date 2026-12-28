USE TMS_DB_ONE;
GO

CREATE OR ALTER VIEW dbo.vw_Learner_Enrollment
AS
SELECT l.Learner_ID, l.Learner_Name, l.Email, l.City,
       e.Enrollment_ID, e.Enrollment_Date, e.Enrollment_Status,
       b.Batch_Name, c.Course_Name, t.Trainer_Name
FROM dbo.Learner l
JOIN dbo.Enrollment e ON l.Learner_ID = e.Learner_ID
JOIN dbo.Batch b ON e.Batch_ID = b.Batch_ID
JOIN dbo.Course c ON b.Course_ID = c.Course_ID
JOIN dbo.Trainer t ON b.Trainer_ID = t.Trainer_ID;
GO

CREATE OR ALTER VIEW dbo.vw_Course_Enrollment_Summary
AS
SELECT c.Course_ID, c.Course_Name, c.Fee,
       COUNT(e.Enrollment_ID) AS TotalEnrollments
FROM dbo.Course c
LEFT JOIN dbo.Batch b ON c.Course_ID = b.Course_ID
LEFT JOIN dbo.Enrollment e ON b.Batch_ID = e.Batch_ID
GROUP BY c.Course_ID, c.Course_Name, c.Fee;
GO

CREATE OR ALTER VIEW dbo.vw_Attendance_Summary
AS
SELECT l.Learner_ID, l.Learner_Name,
       COUNT(a.Attendance_ID) AS TotalAttendanceRecords,
       SUM(CASE WHEN a.Status = 'Present' THEN 1 ELSE 0 END) AS PresentCount,
       SUM(CASE WHEN a.Status = 'Absent' THEN 1 ELSE 0 END) AS AbsentCount
FROM dbo.Learner l
LEFT JOIN dbo.Enrollment e ON l.Learner_ID = e.Learner_ID
LEFT JOIN dbo.Attendance a ON e.Enrollment_ID = a.Enrollment_ID
GROUP BY l.Learner_ID, l.Learner_Name;
GO

SELECT * FROM dbo.vw_Learner_Enrollment;
SELECT * FROM dbo.vw_Course_Enrollment_Summary;
SELECT * FROM dbo.vw_Attendance_Summary;
GO
