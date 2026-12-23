create database temp3;
go

use temp3;
go

create table Learner (
    Learner_ID int primary key,
    Learner_Name varchar(50) not null
);

create table Course (
    Course_ID int primary key,
    Course_Name varchar(50) not null
);

create table Trainer (
    Trainer_ID int primary key,
    Trainer_Name varchar(50) not null
);

create table Batch (
    Batch_ID int primary key,
    Batch_Name varchar(50),
    Course_ID int foreign key references Course(Course_ID),
    Trainer_ID int foreign key references Trainer(Trainer_ID)
);

create table Enrollment (
    Enrollment_ID int primary key,
    Learner_ID int foreign key references Learner(Learner_ID),
    Course_ID int foreign key references Course(Course_ID),
    Batch_ID int foreign key references Batch(Batch_ID),
    Enrollment_Date date,
    Completion_Status varchar(20)
);

create table Attendance (
    Attendance_ID int primary key,
    Enrollment_ID int foreign key references Enrollment(Enrollment_ID),
    Attendance_Date date,
    Status varchar(20)
);


insert into Learner values
(101, 'Arun'),
(102, 'Gopi'),
(103, 'Priya'),
(104, 'Rahul'),
(105, 'Anand'),
(106, 'Kumar'),
(107, 'Divya'),
(108, 'Ravi'),
(109, 'Meena'),
(110, 'Vijay');

insert into Course values
(1, 'Python'),
(2, 'SQL'),
(3, 'Java'),
(4, 'MongoDB'),
(5, 'Spark'),
(6, 'Data Analytics');

insert into Trainer values
(1, 'Kumar'),
(2, 'Divya'),
(3, 'Ravi'),
(4, 'Priya');

insert into Batch values
(101, 'Python-A', 1, 1),
(102, 'SQL-A', 2, 2),
(103, 'Java-A', 3, 1),
(104, 'MongoDB-A', 4, 2),
(105, 'Spark-A', 5, 3),
(106, 'Analytics-A', 6, 3),
(107, 'Python-B', 1, 1);

insert into Enrollment values
(1, 101, 1, 101, '2026-01-05', 'Completed'),
(2, 102, 1, 101, '2026-01-06', 'Completed'),
(3, 103, 2, 102, '2026-01-07', 'Completed'),
(4, 104, 2, 102, '2026-01-08', 'In Progress'),
(5, 105, 3, 103, '2026-01-09', 'Completed'),
(6, 106, 4, 104, '2026-01-10', 'Completed'),
(7, 107, 4, 104, '2026-02-05', 'In Progress'),
(8, 108, 5, 105, '2026-02-06', 'Completed'),
(9, 109, 6, 106, '2026-02-07', 'In Progress'),
(10, 110, 1, 107, '2026-02-08', 'Completed');

insert into Attendance values
(1, 1, '2026-01-10', 'Present'),
(2, 2, '2026-01-10', 'Absent'),
(3, 3, '2026-01-11', 'Present'),
(4, 4, '2026-01-11', 'Present'),
(5, 5, '2026-01-12', 'Absent'),
(6, 6, '2026-01-12', 'Present'),
(7, 7, '2026-02-10', 'Present'),
(8, 8, '2026-02-10', 'Absent'),
(9, 9, '2026-02-11', 'Present'),
(10, 10, '2026-02-11', 'Present');

select top 5
    C.Course_Name,
    count(E.Learner_ID) as Total_Completed
from Course C
inner join Enrollment E
on C.Course_ID = E.Course_ID
where E.Completion_Status = 'Completed'
group by C.Course_ID, C.Course_Name
order by Total_Completed desc;

select
    year(Attendance_Date) as Attendance_Year,
    month(Attendance_Date) as Attendance_Month,
    count(*) as Total_Sessions,
    sum(case
        when Status = 'Present' then 1
        else 0
    end) as Present_Sessions,
    cast(
        100.0 * sum(case
            when Status = 'Present' then 1
            else 0
        end) / nullif(count(*), 0)
        as decimal(5,2)
    ) as Attendance_Percentage
from Attendance
group by
    year(Attendance_Date),
    month(Attendance_Date)
order by
    Attendance_Year,
    Attendance_Month;

with TrainerLoad as
(
    select
        T.Trainer_ID,
        T.Trainer_Name,
        count(B.Batch_ID) as Total_Batches
    from Trainer T
    left join Batch B
    on T.Trainer_ID = B.Trainer_ID
    group by T.Trainer_ID, T.Trainer_Name
)
select *
from TrainerLoad
where Total_Batches >
(
    select avg(cast(Total_Batches as decimal(10,2)))
    from TrainerLoad
);

use temp3;
go

select * from Learner;
select * from Course;
select * from Trainer;
select * from Batch;
select * from Enrollment;
select * from Attendance;