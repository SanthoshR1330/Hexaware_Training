create database temp71;
go

use temp71;
go

create table Learner (
    Learner_ID int primary key,
    Learner_Name varchar(100) not null,
    Email varchar(100) unique,
    Department varchar(50),
    Age int
);

create table Trainer (
    Trainer_ID int primary key,
    Trainer_Name varchar(100) not null
);

create table Course (
    Course_ID int primary key,
    Course_Name varchar(100) not null,
    Fee decimal(10,2) not null check (Fee > 0)
);

create table Batch (
    Batch_ID int primary key,
    Batch_Name varchar(100) not null,
    Course_ID int not null,
    Trainer_ID int not null,
    foreign key (Course_ID) references Course(Course_ID),
    foreign key (Trainer_ID) references Trainer(Trainer_ID)
);

create table Enrollment (
    Enrollment_ID int primary key,
    Learner_ID int not null,
    Batch_ID int not null,
    Enrollment_Date date default getdate(),
    foreign key (Learner_ID) references Learner(Learner_ID),
    foreign key (Batch_ID) references Batch(Batch_ID)
);

create table Attendance (
    Attendance_ID int primary key,
    Enrollment_ID int not null,
    Attendance_Date date not null,
    Status varchar(10) not null check (Status in ('Present', 'Absent')),
    foreign key (Enrollment_ID) references Enrollment(Enrollment_ID)
);

create table Assessment_Score (
    Score_ID int primary key,
    Learner_ID int not null,
    Course_ID int not null,
    Score int check (Score between 0 and 100),
    foreign key (Learner_ID) references Learner(Learner_ID),
    foreign key (Course_ID) references Course(Course_ID)
);
go


insert into Learner values
(101, 'Amit', 'amit@gmail.com', 'AIDS', 21),
(102, 'Bhavi', 'bhavi@gmail.com', 'CSE', 22),
(103, 'Ravi', 'ravi@gmail.com', 'IT', 20),
(104, 'Neha', 'neha@gmail.com', 'AIDS', 23),
(105, 'Karan', 'karan@gmail.com', 'ECE', 21),
(106, 'Gokul', 'gokul@gmail.com', 'CSE', 24);

insert into Trainer values
(1, 'Ramesh'),
(2, 'Priya'),
(3, 'Karthik');

insert into Course values
(201, 'Python', 5000),
(202, 'SQL', 4000),
(203, 'Java', 6000),
(204, 'Data Science', 7000);

insert into Batch values
(301, 'Python-A', 201, 1),
(302, 'SQL-A', 202, 2),
(303, 'Java-A', 203, 3),
(304, 'Python-B', 201, 1),
(305, 'DS-A', 204, 1);

insert into Enrollment values
(1, 101, 301, '2026-12-01'),
(2, 102, 302, '2026-12-02'),
(3, 103, 305, '2026-12-03'),
(4, 104, 303, '2026-12-04'),
(5, 105, 304, '2026-12-05'),
(6, 106, 305, '2026-12-06');

insert into Attendance values
(1, 1, '2026-12-10', 'Present'),
(2, 1, '2026-12-11', 'Present'),
(3, 1, '2026-12-12', 'Absent'),
(4, 2, '2026-12-10', 'Present'),
(5, 3, '2026-12-10', 'Present'),
(6, 3, '2026-12-11', 'Present'),
(7, 3, '2026-12-12', 'Present'),
(8, 4, '2026-12-10', 'Present'),
(9, 6, '2026-12-10', 'Present');

insert into Assessment_Score values
(1, 101, 201, 85),
(2, 102, 202, 72),
(3, 103, 204, 90),
(4, 104, 203, 65),
(5, 105, 201, 80),
(6, 106, 204, 95);
go

select l.Learner_ID, l.Learner_Name, c.Course_Name, c.Fee
from Learner l
join Enrollment e on l.Learner_ID = e.Learner_ID
join Batch b on e.Batch_ID = b.Batch_ID
join Course c on b.Course_ID = c.Course_ID
where c.Fee = (select max(Fee) from Course);

select l.Learner_Name, count(a.Attendance_ID) as Total_Present
from Learner l
join Enrollment e on l.Learner_ID = e.Learner_ID
join Attendance a on e.Enrollment_ID = a.Enrollment_ID
where a.Status = 'Present'
group by l.Learner_ID, l.Learner_Name
having count(a.Attendance_ID) > (
    select avg(cast(Total_Present as decimal(10,2)))
    from (
        select count(a2.Attendance_ID) as Total_Present
        from Learner l2
        left join Enrollment e2 on l2.Learner_ID = e2.Learner_ID
        left join Attendance a2
        on e2.Enrollment_ID = a2.Enrollment_ID
        and a2.Status = 'Present'
        group by l2.Learner_ID
    ) x
);

select t.Trainer_ID, t.Trainer_Name, count(b.Batch_ID) as Total_Batches
from Trainer t
join Batch b on t.Trainer_ID = b.Trainer_ID
group by t.Trainer_ID, t.Trainer_Name
having count(b.Batch_ID) > (
    select avg(cast(Batch_Count as decimal(10,2)))
    from (
        select count(b2.Batch_ID) as Batch_Count
        from Trainer t2
        left join Batch b2 on t2.Trainer_ID = b2.Trainer_ID
        group by t2.Trainer_ID
    ) x
);