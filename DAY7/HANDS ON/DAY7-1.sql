create database LearnerDB;
go

use LearnerDB;


use LearnerDB;
go

create table Learner (
    Learner_ID int primary key,
    Learner_Name varchar(50) not null,
    Email varchar(100) unique,
    City varchar(50)
);

create table Course (
    Course_ID int primary key,
    Course_Name varchar(100) not null
);

create table Enrollment (
    Enrollment_ID int primary key,
    Learner_ID int foreign key references Learner(Learner_ID),
    Course_ID int foreign key references Course(Course_ID),
    Enrollment_Date date,
    Enrollment_Status varchar(20)
);

create table Attendance (
    Attendance_ID int primary key,
    Enrollment_ID int foreign key references Enrollment(Enrollment_ID),
    Attendance_Date date,
    Status varchar(20)
);


insert into Learner values
(101, 'Arun', 'arun@gmail.com', 'Karur'),
(102, 'Gopi', 'gopi@gmail.com', 'Trichy'),
(103, 'Priya', 'priya@gmail.com', 'Salem'),
(104, 'Rahul', 'rahul@gmail.com', 'Erode'),
(105, 'Anand', 'anand@gmail.com', 'Karur'),
(106, 'Divya', 'divya@gmail.com', 'Chennai'),
(107, 'Kumar', 'kumar@gmail.com', 'Madurai');

insert into Course values
(1, 'Python'),
(2, 'SQL'),
(3, 'Java'),
(4, 'MongoDB');

insert into Enrollment values
(501, 101, 1, '2026-01-05', 'Completed'),
(502, 102, 1, '2026-01-06', 'In Progress'),
(503, 103, 2, '2026-01-07', 'Completed'),
(504, 104, 2, '2026-01-08', 'In Progress'),
(505, 105, 3, '2026-02-05', 'Completed'),
(506, 106, 4, '2026-02-06', 'In Progress');

insert into Attendance values
(1, 501, '2026-01-10', 'Present'),
(2, 501, '2026-01-11', 'Absent'),
(3, 502, '2026-01-10', 'Present'),
(4, 502, '2026-01-11', 'Present'),
(5, 503, '2026-01-12', 'Absent'),
(6, 503, '2026-01-13', 'Present'),
(7, 504, '2026-01-12', 'Present'),
(8, 505, '2026-02-10', 'Absent'),
(9, 505, '2026-02-11', 'Present'),
(10, 506, '2026-02-10', 'Present');

select
    L.Learner_ID,
    L.Learner_Name,
    C.Course_Name,
    E.Enrollment_Date,
    E.Enrollment_Status
from Learner L
inner join Enrollment E
on L.Learner_ID = E.Learner_ID
inner join Course C
on E.Course_ID = C.Course_ID;

select
    C.Course_Name,
    count(E.Enrollment_ID) as Total_Enrollment
from Course C
left join Enrollment E
on C.Course_ID = E.Course_ID
group by C.Course_ID, C.Course_Name;

select
    L.Learner_ID,
    L.Learner_Name
from Learner L
left join Enrollment E
on L.Learner_ID = E.Learner_ID
where E.Enrollment_ID is null;

select
    L.Learner_Name,
    C.Course_Name,
    A.Attendance_Date,
    A.Status
from Learner L
inner join Enrollment E
on L.Learner_ID = E.Learner_ID
inner join Course C
on E.Course_ID = C.Course_ID
inner join Attendance A
on E.Enrollment_ID = A.Enrollment_ID;

select
    L.Learner_Name,
    count(A.Attendance_ID) as Total_Sessions,
    sum(case
        when A.Status = 'Present' then 1
        else 0
    end) as Total_Present,
    sum(case
        when A.Status = 'Absent' then 1
        else 0
    end) as Total_Absent
from Learner L
left join Enrollment E
on L.Learner_ID = E.Learner_ID
left join Attendance A
on E.Enrollment_ID = A.Enrollment_ID
group by L.Learner_ID, L.Learner_Name;

use LearnerDB;
go

select * from Learner;
select * from Course;
select * from Enrollment;
select * from Attendance;