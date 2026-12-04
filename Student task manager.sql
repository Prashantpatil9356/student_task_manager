create database student_task_manager;

use student_task_manager;
create table students
(
student_id int primary key auto_increment,
first_name varchar(100),
last_name varchar(100),
gender varchar(20),
mobile_no varchar(20),
email varchar(100),
course_name varchar(100),
admission_date date
);

insert into students
(
first_name,
last_name,
gender,
mobile_no,
email,
course_name,
admission_date
)
values
('Rahul', 'Patil', 'Male', '9284348776', 'rahul@test.com', 'Python', curdate());

use student_task_manager;
select * from students;

create table attendance
(
attendance_id int PRIMARY KEY auto_increment,
student_id int,
attendance_date date,
attendance_status varchar(20),
FOREIGN KEY (student_id)
REFERENCES students(student_id)
);

show databases;

show tables;

describe attendance;

ALTER TABLE attendance
ADD COLUMN remarks TEXT;

select
students.first_name,
students.last_name,
attendance.attendance_date,
attendance.attendance_status
from attendance
inner join students
on attendance.student_id = students.student_id;
