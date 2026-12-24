CREATE OR ALTER VIEW vw_learner_progress
AS
SELECT
    L.Learner_ID,
    L.Learner_Name,
    C.Course_Name,
    COUNT(A.Score_ID) AS Total_Assessments,
    AVG(CAST(A.Score AS DECIMAL(10,2))) AS Average_Score
FROM Learner L
JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
JOIN Course C
    ON E.Course_ID = C.Course_ID
LEFT JOIN Assessment_Score A
    ON E.Enrollment_ID = A.Enrollment_ID
GROUP BY
    L.Learner_ID,
    L.Learner_Name,
    C.Course_Name;
GO
 
SELECT * FROM vw_learner_progress;
 
 
CREATE OR ALTER VIEW vw_course_utilization
AS
SELECT
    C.Course_ID,
    C.Course_Name,
    COUNT(DISTINCT B.Batch_ID) AS Total_Batches,
    COUNT(E.Enrollment_ID) AS Total_Enrollments
FROM Course C
LEFT JOIN Batch B
    ON C.Course_ID = B.Course_ID
LEFT JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID
GROUP BY
    C.Course_ID,
    C.Course_Name;
GO
 
SELECT * FROM vw_course_utilization;
 
 
CREATE OR ALTER VIEW vw_trainer_load
AS
SELECT
    T.Trainer_ID,
    T.Trainer_Name,
    COUNT(DISTINCT B.Batch_ID) AS Total_Batches,
    COUNT(E.Enrollment_ID) AS Total_Learners
FROM Trainer T
LEFT JOIN Batch B
    ON T.Trainer_ID = B.Trainer_ID
LEFT JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID
GROUP BY
    T.Trainer_ID,
    T.Trainer_Name;
GO
 
SELECT * FROM vw_trainer_load;