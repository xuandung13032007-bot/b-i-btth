create database HR_Management;
use HR_Management;
-- Tạo các bảng 
create table Department(
dept_id int primary key auto_increment,
dept_name varchar(100) not null unique 
);
create table employee(
emp_id int primary key auto_increment,
emp_fullname varchar(100) not null,
emp_email varchar(150) not null unique,
emp_hire_date date,
dept_id int,
foreign key(dept_id) references Department(dept_id)
);
-- Thêm dữ liệu vào các bảng
insert into Department(dept_name)
value ('Nhân sự'
'Kế toán'
'IT');
select * from department ;
-- Thêm một nhân viên thuộc phòng nhân sự , 1 nhân viên thuộc   kế toán 
insert into employee(emp_fullname, emp_email,emp_hire_date,dept_id)
values ( 'trịnh mai hương', 'huongtm@gmail.com', '2025-06-20','1'),
('trịnh quốc an','annq@gmail.com','2024-10-29','3');
select * from employee;
select *
from employee
where dept_id= '3';
set sql_safe_updates ='0';
update employee
set dept_id ='2'
where emt_fullname ='Nguyễn Quốc An';
delete from employee
where emp_fullname='Trịnh Mai Hương';
delete from department
where dept_name='Nhân sự';

