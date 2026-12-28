CREATE OR ALTER TRIGGER trg_enrollment_audit
ON Enrollment
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- INSERT operation
    INSERT INTO Enrollment_Audit
        (Enrollment_ID, Action_Type)
    SELECT
        I.Enrollment_ID,
        'INSERT'
    FROM inserted I
    WHERE NOT EXISTS
    (
        SELECT 1
        FROM deleted D
        WHERE D.Enrollment_ID = I.Enrollment_ID
    );

    -- UPDATE operation
    INSERT INTO Enrollment_Audit
        (Enrollment_ID, Action_Type)
    SELECT
        I.Enrollment_ID,
        'UPDATE'
    FROM inserted I
    INNER JOIN deleted D
        ON I.Enrollment_ID = D.Enrollment_ID;

    -- DELETE operation
    INSERT INTO Enrollment_Audit
        (Enrollment_ID, Action_Type)
    SELECT
        D.Enrollment_ID,
        'DELETE'
    FROM deleted D
    WHERE NOT EXISTS
    (
        SELECT 1
        FROM inserted I
        WHERE I.Enrollment_ID = D.Enrollment_ID
    );

END;

-- after update trigger on learner

create or alter trigger trg_learner_city_update
on learner
after update
as
begin
    select
        d.learner_id,
        d.city as old_city,
        i.city as new_city
    from deleted d
    inner join inserted i
        on d.learner_id = i.learner_id;
end;

-- test update trigger
update learner
set city = 'chennai'
where learner_id in (101, 102, 103);

-- after insert trigger on course
create or alter trigger trg_course_insert
on course
after insert
as
begin
    select * from inserted;
end;

-- insert three courses

insert into course
(course_id, course_name, fee, duration)
values
(301, 'c programming', 10000, 30),
(302, 'c++ programming', 12000, 40),
(303, 'python programming', 15000, 45);

-- verify course records

select * from course
where course_id in (301, 302, 303);


-- prevent negative course fees
create or alter trigger trg_course_fee_validation
on course
after insert, update
as
begin
    set nocount on;
    if exists (
        select 1
        from inserted
        where isnull(fee, 0) < 0
    )
    begin
        raiserror('course fee cannot be negative', 16, 1);
        rollback transaction;
    end;
end;

-- test negative course fee
update course
set fee = -5000
where course_id = 301;

-- check course fee
select * from course
where course_id = 301;

-- disable trigger
disable trigger trg_course_fee_validation
on course;

-- enable trigger
enable trigger trg_course_fee_validation
on course;