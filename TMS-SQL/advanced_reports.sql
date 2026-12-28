USE TMS_DB_ONE;
GO

-- GROUP BY and COUNT
SELECT c.Course_Name, COUNT(e.Enrollment_ID) AS TotalEnrollments
FROM dbo.Course c
LEFT JOIN dbo.Batch b ON c.Course_ID = b.Course_ID
LEFT JOIN dbo.Enrollment e ON b.Batch_ID = e.Batch_ID
GROUP BY c.Course_Name
ORDER BY TotalEnrollments DESC;

-- HAVING
SELECT b.Batch_Name, COUNT(e.Enrollment_ID) AS TotalLearners
FROM dbo.Batch b
LEFT JOIN dbo.Enrollment e ON b.Batch_ID = e.Batch_ID
GROUP BY b.Batch_Name
HAVING COUNT(e.Enrollment_ID) >= 2;

-- Attendance summary with conditional aggregation
SELECT c.Course_Name, b.Batch_Name,
       COUNT(DISTINCT e.Learner_ID) AS TotalLearners,
       SUM(CASE WHEN a.Status = 'Present' THEN 1 ELSE 0 END) AS TotalPresentRecords,
       SUM(CASE WHEN a.Status = 'Absent' THEN 1 ELSE 0 END) AS TotalAbsentRecords,
       SUM(CASE WHEN a.Status = 'Late' THEN 1 ELSE 0 END) AS TotalLateRecords
FROM dbo.Batch b
JOIN dbo.Course c ON b.Course_ID = c.Course_ID
LEFT JOIN dbo.Enrollment e ON b.Batch_ID = e.Batch_ID
LEFT JOIN dbo.Attendance a ON e.Enrollment_ID = a.Enrollment_ID
GROUP BY c.Course_Name, b.Batch_Name;

-- Scalar subquery: courses costing more than average
SELECT Course_Name, Fee
FROM dbo.Course
WHERE Fee > (SELECT AVG(Fee) FROM dbo.Course);

-- Correlated subquery: learners enrolled in at least one batch
SELECT l.Learner_ID, l.Learner_Name
FROM dbo.Learner l
WHERE EXISTS
(
    SELECT 1 FROM dbo.Enrollment e
    WHERE e.Learner_ID = l.Learner_ID
);

-- NOT EXISTS: learners without enrollment
SELECT l.Learner_ID, l.Learner_Name
FROM dbo.Learner l
WHERE NOT EXISTS
(
    SELECT 1 FROM dbo.Enrollment e
    WHERE e.Learner_ID = l.Learner_ID
);

-- Average score by course
SELECT c.Course_Name, AVG(a.Score) AS AverageScore, MAX(a.Score) AS HighestScore
FROM dbo.Assessment_Score a
JOIN dbo.Enrollment e ON a.Enrollment_ID = e.Enrollment_ID
JOIN dbo.Batch b ON e.Batch_ID = b.Batch_ID
JOIN dbo.Course c ON b.Course_ID = c.Course_ID
GROUP BY c.Course_Name
ORDER BY AverageScore DESC;

-- Ranking using a window function
SELECT l.Learner_Name, a.Assessment_Name, a.Score,
       DENSE_RANK() OVER (PARTITION BY a.Assessment_Name ORDER BY a.Score DESC) AS ScoreRank
FROM dbo.Assessment_Score a
JOIN dbo.Enrollment e ON a.Enrollment_ID = e.Enrollment_ID
JOIN dbo.Learner l ON e.Learner_ID = l.Learner_ID;
GO
