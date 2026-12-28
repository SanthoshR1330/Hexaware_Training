drop table enrollment_audit;
-- create enrollment audit table
create table enrollment_audit (
    audit_id int identity(1,1) primary key,
    enrollment_id int,
    action_type varchar(20),
    action_date datetime default getdate()
);

-- after insert trigger on enrollment
create or alter trigger trg_enrollment_insert
on enrollment
after insert
as
begin
    insert into enrollment_audit
    (enrollment_id, action_type)
    select enrollment_id, 'insert'
    from inserted;
end;

-- test insert trigger
insert into enrollment
(enrollment_id, learner_id, batch_id, enrollment_date, course_id)
values
(8, 101, 301, getdate(), 201);

-- after update trigger on enrollment
create or alter trigger trg_enrollment_update
on enrollment
after update
as
begin
    insert into enrollment_audit
    (enrollment_id, action_type)
    select enrollment_id, 'update'
    from inserted;
end;

-- test update trigger
update enrollment
set enrollment_date = '2026-12-28'
where enrollment_id = 8;

-- after delete trigger on enrollment
create or alter trigger trg_enrollment_delete
on enrollment
after delete
as
begin
    insert into enrollment_audit
    (enrollment_id, action_type)
    select enrollment_id, 'delete'
    from deleted;
end;

-- test delete trigger
delete from enrollment
where enrollment_id = 8;

select * from enrollment_audit;