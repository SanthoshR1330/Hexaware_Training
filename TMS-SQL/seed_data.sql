USE TMS_DB_ONE;
GO

INSERT INTO dbo.Learner (Learner_ID, Learner_Name, Email, Age, City) VALUES
(101,'Arun Kumar','arun@example.com',21,'Coimbatore'),
(102,'Priya S','priya@example.com',22,'Chennai'),
(103,'Karthik R','karthik@example.com',20,'Bangalore'),
(104,'Meena V','meena@example.com',23,'Madurai'),
(105,'Divya P','divya@example.com',21,'Salem'),
(106,'Rahul M','rahul@example.com',24,'Coimbatore'),
(107,'Nila K','nila@example.com',22,'Erode');

INSERT INTO dbo.Course (Course_ID, Course_Name, Duration_Days, Fee) VALUES
(201,'Python Programming',30,8500.00),
(202,'SQL Server',25,7500.00),
(203,'Java Programming',35,9000.00),
(204,'MongoDB',20,7000.00),
(205,'Data Science',45,12000.00);

INSERT INTO dbo.Trainer (Trainer_ID, Trainer_Name, Email) VALUES
(301,'Ramesh','ramesh.trainer@example.com'),
(302,'Kavitha','kavitha.trainer@example.com'),
(303,'Suresh','suresh.trainer@example.com'),
(304,'Anitha','anitha.trainer@example.com');

INSERT INTO dbo.Batch (Batch_ID, Batch_Name, Course_ID, Trainer_ID, Start_Date, End_Date) VALUES
(401,'PY-DEC-A',201,301,'2026-12-01','2026-12-30'),
(402,'SQL-DEC-A',202,302,'2026-12-01','2026-12-25'),
(403,'JAVA-DEC-A',203,303,'2026-12-05','2027-01-08'),
(404,'MONGO-DEC-A',204,304,'2026-12-10','2026-12-29');

INSERT INTO dbo.Enrollment (Enrollment_ID, Learner_ID, Batch_ID, Enrollment_Date, Enrollment_Status) VALUES
(501,101,401,'2026-12-01','Active'),
(502,102,401,'2026-12-01','Active'),
(503,103,402,'2026-12-02','Active'),
(504,104,402,'2026-12-02','Active'),
(505,105,403,'2026-12-06','Active'),
(506,106,404,'2026-12-11','Completed'),
(507,101,402,'2026-12-03','Active'),
(508,107,403,'2026-12-07','Active');

INSERT INTO dbo.Attendance (Attendance_ID, Enrollment_ID, Attendance_Date, Status) VALUES
(601,501,'2026-12-15','Present'),
(602,502,'2026-12-15','Absent'),
(603,503,'2026-12-15','Present'),
(604,504,'2026-12-15','Late'),
(605,505,'2026-12-15','Present'),
(606,506,'2026-12-15','Present'),
(607,507,'2026-12-15','Absent'),
(608,508,'2026-12-15','Present'),
(609,501,'2026-12-16','Present'),
(610,502,'2026-12-16','Present'),
(611,503,'2026-12-16','Absent'),
(612,504,'2026-12-16','Present');

INSERT INTO dbo.Assessment_Score (Assessment_ID, Enrollment_ID, Assessment_Name, Score, Assessment_Date) VALUES
(701,501,'SQL Basics',88,'2026-12-18'),
(702,502,'SQL Basics',76,'2026-12-18'),
(703,503,'SQL Basics',92,'2026-12-18'),
(704,504,'SQL Basics',67,'2026-12-18'),
(705,505,'Java Basics',81,'2026-12-19'),
(706,506,'MongoDB Basics',95,'2026-12-20'),
(707,507,'SQL Basics',73,'2026-12-18'),
(708,508,'Java Basics',84,'2026-12-19');
GO

-- Verify row counts
SELECT 'Learner' AS TableName, COUNT(*) AS TotalRows FROM dbo.Learner
UNION ALL SELECT 'Course', COUNT(*) FROM dbo.Course
UNION ALL SELECT 'Trainer', COUNT(*) FROM dbo.Trainer
UNION ALL SELECT 'Batch', COUNT(*) FROM dbo.Batch
UNION ALL SELECT 'Enrollment', COUNT(*) FROM dbo.Enrollment
UNION ALL SELECT 'Attendance', COUNT(*) FROM dbo.Attendance
UNION ALL SELECT 'Assessment_Score', COUNT(*) FROM dbo.Assessment_Score;
GO
