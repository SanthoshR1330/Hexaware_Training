-- Day 5: sample data, queries and failed tests. Run after schema.sql
USE TMS_DB;
GO
-- 1. INSERT
INSERT INTO Learner (LearnerID, LearnerName, Email, DOB) VALUES
(101,'Amit','amit@tms.com','2002-04-11'),
(102,'Nisha','nisha@tms.com','2001-09-23'),
(103,'Ravi','ravi@tms.com','2003-01-05'),
(104,'Priya','priya@tms.com','2002-07-19'),
(105,'Karan','karan@tms.com','2000-12-02'),
(106,'Sneha','sneha@tms.com','2001-03-15');
INSERT INTO Course VALUES (1,'Python',15000.00,8), (2,'Java',18000.00,10), (3,'SQL Server',12000.00,6);
INSERT INTO Trainer VALUES (1,'Bhavna','bhavna@tms.com'), (2,'Amit Sharma','asharma@tms.com'), (3,'Divya','divya@tms.com');
INSERT INTO Batch VALUES
(1,'PY-DEC',1,1,'2026-12-01','2027-01-26'),
(2,'JAVA-DEC',2,2,'2026-12-07','2027-02-15'),
(3,'SQL-DEC',3,3,'2026-12-10','2027-01-21');
INSERT INTO Enrollment (EnrollmentID, LearnerID, BatchID) VALUES
(1,101,1), (2,102,1), (3,103,2), (4,104,3), (5,105,2);
INSERT INTO Attendance VALUES
(1,1,'2026-12-14','Present'), (2,1,'2026-12-15','Present'),
(3,2,'2026-12-14','Present'), (4,2,'2026-12-16','Absent'),
(5,3,'2026-12-15','Present'), (6,3,'2026-12-16','Present'),
(7,4,'2026-12-15','Absent'),  (8,5,'2026-12-15','Present');
INSERT INTO Assessment_Score VALUES
(1,1,'Test 1',85.50,'2026-12-18'), (2,2,'Test 1',92.00,'2026-12-18'),
(3,3,'Test 1',68.00,'2026-12-18'), (4,4,'Test 1',74.50,'2026-12-18'),
(5,5,'Test 1',59.00,'2026-12-18');
GO
-- 2. SELECT all records
SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;
SELECT * FROM Assessment_Score;
-- 3. WHERE
SELECT * FROM Learner WHERE DOB >= '2002-01-01';
SELECT * FROM Learner WHERE LearnerName LIKE 'P%';
-- 4. UPDATE
UPDATE Course SET Fee = 16000.00 WHERE CourseID = 1;
SELECT * FROM Course WHERE CourseID = 1;
-- 5. DELETE a record with no dependent records (Sneha has no enrollment)
DELETE FROM Learner WHERE LearnerID = 106;
SELECT * FROM Learner;
-- 6. JOIN: learner, course, batch, trainer
SELECT l.LearnerName, c.CourseName, b.BatchName, t.TrainerName
FROM Enrollment e
JOIN Learner l ON l.LearnerID = e.LearnerID
JOIN Batch   b ON b.BatchID   = e.BatchID
JOIN Course  c ON c.CourseID  = b.CourseID
JOIN Trainer t ON t.TrainerID = b.TrainerID;
-- 7. Attendance and assessment (grouped first to avoid repeated rows)
SELECT l.LearnerName, a.PresentDays, a.TotalDays, s.AssessmentName, s.Score
FROM Enrollment e
JOIN Learner l ON l.LearnerID = e.LearnerID
JOIN (SELECT EnrollmentID,
             SUM(CASE WHEN Status='Present' THEN 1 ELSE 0 END) AS PresentDays,
             COUNT(*) AS TotalDays
      FROM Attendance GROUP BY EnrollmentID) a ON a.EnrollmentID = e.EnrollmentID
JOIN Assessment_Score s ON s.EnrollmentID = e.EnrollmentID;
GO
-- 8. DELIBERATELY FAILED TESTS (errors are expected; screenshot them)
-- Invalid FOREIGN KEY: learner 999 does not exist
BEGIN TRY
    INSERT INTO Enrollment (EnrollmentID, LearnerID, BatchID) VALUES (10,999,1);
END TRY
BEGIN CATCH
    SELECT ERROR_NUMBER() AS ErrorNo, ERROR_MESSAGE() AS ForeignKeyError;
END CATCH;
-- CHECK violation: score above 100
BEGIN TRY
    INSERT INTO Assessment_Score VALUES (10,1,'Test 2',150,'2026-12-19');
END TRY
BEGIN CATCH
    SELECT ERROR_NUMBER() AS ErrorNo, ERROR_MESSAGE() AS CheckError;
END CATCH;
-- UNIQUE violation: duplicate email
BEGIN TRY
    INSERT INTO Learner (LearnerID, LearnerName, Email) VALUES (110,'Test','amit@tms.com');
END TRY
BEGIN CATCH
    SELECT ERROR_NUMBER() AS ErrorNo, ERROR_MESSAGE() AS UniqueError;
END CATCH;
-- NOT NULL violation
BEGIN TRY
    INSERT INTO Learner (LearnerID, LearnerName, Email) VALUES (111,NULL,'x@tms.com');
END TRY
BEGIN CATCH
    SELECT ERROR_NUMBER() AS ErrorNo, ERROR_MESSAGE() AS NotNullError;
END CATCH;
