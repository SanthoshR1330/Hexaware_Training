--after trigger insert 
create trigger trg_learner_insert1
on learner
after insert
as
begin
    print 'new learner inserted successfully';
end;
-- insert
insert into learner
(learner_id, learner_name, email, age, city)
values
(107, 'test learner', 'test@gmail.com', 25, 'jodhpur');

--after trigger update
create trigger trg_learner_update
on learner
after update
as
begin
    print 'learner details updated successfully';
end;
-- update
update learner
set city = 'chennai'
where learner_id = 101;


--after trigger delete
create trigger trg_learner_delete1
on learner
after delete
as
begin
    print 'learner deleted successfully';
end;
-- delete
delete from learner
where learner_id = 110;


--instead of create 
create trigger trg_insert
on learner
instead of insert
as
begin
    print 'insert operation executed';

    insert into learner
    select * from inserted;
end;
--instead of update
create trigger trg_update
on learner
instead of update
as
begin
    print 'update operation executed';

    update learner
    set city = 'chennai'
    where learner_id in (
        select learner_id from inserted
    );
end;

--insteadof delete
create trigger trg_delete2
on learner
instead of delete
as
begin
    print 'delete operation executed';

    delete from learner
    where learner_id in (
        select learner_id from deleted
    );
end;

insert into learner
(learner_id, learner_name, email, age, city)
values
(110, 'test', 'test@gmail.com', 25, 'karur');

update learner
set city = 'madurai'
where learner_id = 110;

delete from learner
where learner_id = 110;

----
drop trigger if exists
trg_learner_insert,
trg_learner_delete,
trg_learner_insert1,
trg_learner_update,
trg_learner_delete1,
trg_insert,
trg_update;

-- after insert trigger on course
create trigger trg_course_insert
on course
after insert
as
begin
    print 'new course inserted successfully';
end;

-- test after insert trigger
insert into course
(course_id, course_name, fee)
values
(110, 'python training', 5000);

-- after update trigger on trainer
create trigger trg_trainer_update
on trainer
after update
as
begin
    print 'trainer details updated successfully';
end;

-- test after update trigger
update trainer
set trainer_name = 'arun kumar'
where trainer_id = 1;

-- instead of delete trigger on course
create trigger trg_course_delete
on course
instead of delete
as
begin
    print 'course deletion is not allowed';
end;

-- test instead of delete trigger
delete from course
where course_id = 110;


-----
create or alter trigger trg_learner_email_audit on Learner after update as begin
select D.Learner_ID,D.Email as Old_email,I.Email as New_Email
from deleted D inner join inserted i on D.Learner_ID=I.Learner_ID; End

update Learner set Email='educom@gmail.com' where Learner_ID=103;

-- after update trigger on course
create or alter trigger trg_course_update
on course
after update
as
begin
    select * from inserted;
end;

-- update single row
update course
set fee = 18000
where course_id = 101;

-- update multiple rows
update course
set fee = 20000
where course_id in (102, 103);