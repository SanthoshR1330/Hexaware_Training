USE TMS_Practice1;
GO

CREATE OR ALTER VIEW vw_course_enrollment AS
SELECT
    C.Course_Name,
    C.Fee,
    COUNT(E.Enrollment_ID) AS Total_Enrollments
FROM Course C
LEFT JOIN Enrollment E
    ON C.Course_ID = E.Course_ID
GROUP BY
    C.Course_Name,
    C.Fee;
GO

SELECT * FROM vw_course_enrollment;

--2
SELECT * FROM Learner;
GO

CREATE OR ALTER VIEW vw_chennai_learners
AS
SELECT
    Learner_ID,
    Learner_Name,
    Email,
    City
FROM Learner
WHERE City = 'Chennai'
WITH CHECK OPTION;
GO

SELECT * FROM vw_chennai_learners;
GO


--3

update vw_bangalore_learners set City='Bangalore' where Learner_ID=104;


