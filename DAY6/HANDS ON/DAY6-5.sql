USE TMS_Course_DB;

select upper(Course_Name) as Course_upper from Course;
select course_name, len(course_name) as name_length from Course;
select course_name,fee, ceiling(fee*0.18) as GST , ceiling(fee*1.18) as Total_amount from course;
select getdate() as date;
select Enrollment_ID, YEAR(Enrollment_Date) as Enrollment_Year,MONTH(Enrollment_Date) as Enrollment_Month from Enrollment;
select count(*) as Total_Learners from Learner;
select sum(fee) as Total_fee, ceiling(avg(fee)) as Average_fee from Course;
select course_id,count(Learner_ID) as Total_Enrollment from enrollment group by course_id having count(Learner_ID)>1;
select max(fee) as Maximum_fee ,min(fee) as Minimum_fee from course;