-- task 1 -> get all courses

create or alter procedure sp_get_all_courses
as
begin
    select * from course;
end;

exec sp_get_all_courses;


-- task 2 -> get all trainers

create or alter procedure sp_get_all_trainers
as
begin
    select * from trainer;
end;

exec sp_get_all_trainers;


-- task 3 -> get all batches

create or alter procedure sp_get_all_batches
as
begin
    select * from batch;
end;

exec sp_get_all_batches;


---
CREATE OR ALTER PROCEDURE sp_get_learner_by_id
    @Learner_ID INT
AS
BEGIN
    SELECT *
    FROM Learner
    WHERE Learner_ID = @Learner_ID;
END;
GO
 
Execute:
 
EXEC sp_get_learner_by_id
    @Learner_ID = 101;
 
---- output parameters
CREATE OR ALTER PROCEDURE sp_get_learner_count
    @Total INT OUTPUT
AS
BEGIN
    SELECT @Total = COUNT(*)
    FROM Learner;
END;
GO
 
Execute:
 
DECLARE @Count INT;
 
EXEC sp_get_learner_count
    @Total = @Count OUTPUT;
 
SELECT @Count AS Total_Learners;

---TASK
-- input parameter -> get learners older than given age

create or alter procedure sp_get_older_learners
    @age int
as
begin
    select *
    from learner
    where age > @age;
end;
go

-- execute

exec sp_get_older_learners @age = 20;
--
DECLARE @Count INT;
 
EXEC sp_get_learner_count
    @Total = @Count OUTPUT;
 
SELECT @Count AS Total_Learners;
 
declare @Total int;
select @Total=count(*) from Learner;
print @Total;
 
declare @Total int;
select @Total=count(*) from Learner;
if @Total>4
begin
print 'Sufficient learner record'
end
else
begin
print 'More Learner records required'
end;
---
--
declare @Total int;
select @Total=count(*) from Learner;
if @Total>4
begin
print 'Sufficient learner record'
end
else
begin
print 'More Learner records required'
end;

--
-- execute output parameter

declare @count int;

exec sp_get_learner_count
    @total = @count output;

select @count as total_learners;


-- count learners using variable

declare @total int;

select @total = count(*) from learner;

print @total;

-- age category using case

select learner_name, age,
case
    when age < 18 then 'minor'
    when age between 18 and 30 then 'young adult'
    else 'adult'
end as age_category
from learner;


-- task 1 -> generate batch report

create or alter procedure sp_generate_batch_report
as
begin
    select
        c.course_name,
        t.trainer_name,
        count(e.enrollment_id) as total_learners
    from batch b
    join course c
        on b.course_id = c.course_id
    join trainer t
        on b.trainer_id = t.trainer_id
    left join enrollment e
        on b.batch_id = e.batch_id
    group by
        c.course_name,
        t.trainer_name;
end;
go

-- execute

exec sp_generate_batch_report;


----
CREATE TABLE Counselling_Followup

(

    Followup_ID INT IDENTITY(1,1) PRIMARY KEY,

    Enrollment_ID INT NOT NULL,

    Learner_ID INT NOT NULL,

    Batch_ID INT NOT NULL,

    Attendance_Percentage DECIMAL(5,2),

    Followup_Date DATETIME DEFAULT GETDATE(),

    Followup_Status VARCHAR(30) DEFAULT 'Pending',
 
    FOREIGN KEY (Enrollment_ID)

        REFERENCES Enrollment(Enrollment_ID),
 
    FOREIGN KEY (Learner_ID)

        REFERENCES Learner(Learner_ID),
 
    FOREIGN KEY (Batch_ID)

        REFERENCES Batch(Batch_ID)

);
 -----
 -- create counselling_followup table

create table counselling_followup
(
    followup_id int identity(1,1) primary key,
    enrollment_id int not null,
    learner_id int not null,
    batch_id int not null,
    attendance_percentage decimal(5,2),
    followup_date datetime default getdate(),
    followup_status varchar(30) default 'pending',

    foreign key (enrollment_id)
        references enrollment(enrollment_id),

    foreign key (learner_id)
        references learner(learner_id),

    foreign key (batch_id)
        references batch(batch_id)
);
-- task -> flag learners with attendance below 75%

create or alter procedure sp_flag_low_attendance
as
begin
    declare @enrollment_id int;
    declare @learner_id int;
    declare @batch_id int;
    declare @attendance_percentage decimal(5,2);

    declare attendance_cursor cursor for
    select
        enrollment_id,
        learner_id,
        batch_id,
        cast(
            sum(case when status = 'Present' then 1 else 0 end) * 100.0
            / count(*) as decimal(5,2)
        ) as attendance_percentage
    from attendance
    group by enrollment_id, learner_id, batch_id;

    open attendance_cursor;

    fetch next from attendance_cursor
    into @enrollment_id, @learner_id, @batch_id, @attendance_percentage;

    while @@fetch_status = 0
    begin
        if @attendance_percentage < 75
        begin
            insert into counselling_followup
                (enrollment_id, learner_id, batch_id, attendance_percentage)
            values
                (@enrollment_id, @learner_id, @batch_id, @attendance_percentage);
        end;

        fetch next from attendance_cursor
        into @enrollment_id, @learner_id, @batch_id, @attendance_percentage;
    end;

    close attendance_cursor;
    deallocate attendance_cursor;
end;
go

exec sp_flag_low_attendance;

select * from counselling_followup;