create database ex;
use ex;
create table Learner_Practical(
Learner_id int primary key,
Learner_name varchar(100) not null,
Email varchar(100) unique);

create table Course_Practical(
Course_id int primary key,
Course_name varchar(100) not null,
Fee decimal(10,2) check(Fee >0));

create table Trainer_Practical(
Trainer_id int primary key,
Trainer_name varchar(100) not null,
Email varchar(100) unique);

create table Enrollment_Practical(
Enrollment_id int primary key,
Learner_id int,
Course_id int,
foreign key (Learner_id) references Learner_practical(Learner_id),
foreign key (Course_id) references Course_practical(Course_id));

insert into Learner_Practical values (101, 'Amit', 'amit@gmail.com'),
(102, 'Rahul', 'rahul@gmail.com'),
(103, 'Priya', 'priya@gmail.com');

insert into Course_Practical values (201, 'Python Programming', 5000.00),
(202, 'Java Programming', 6000.00);

insert into Trainer_Practical values (301, 'Arun', 'arun@gmail.com'),
(302, 'Kumar', 'kumar@gmail.com');

insert into Enrollment_Practical values (401, 101, 201),
(402, 102, 202);


select * from Learner_Practical;
select * from Course_Practical;
select * from Trainer_Practical;
select * from Enrollment_Practical;

alter table Learner_Practical
add City varchar(100);

update Learner_Practical
set City ='Trichy'
where Learner_id=101;

update Learner_Practical
set City ='Karur'
where Learner_id=102;

update Learner_Practical
set City ='Coimbatore'
where Learner_id=103;


select * from Learner_Practical
where City='Karur';


update Course_Practical
set fee=7000.00
where Course_id=202;

select*from Course_Practical;

DELETE FROM Learner_Practical
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollment_Practical
    WHERE Enrollment_Practical.Learner_id = Learner_Practical.Learner_id
);
select * from Learner_Practical;

INSERT INTO Enrollment_Practical
VALUES (403, 999, 201);

SELECT * FROM Learner_Practical;

SELECT * FROM Course_Practical;

SELECT * FROM Trainer_Practical;

SELECT * FROM Enrollment_Practical;




