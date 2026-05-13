create database CompanyDB;
use CompanyDB;

create table Department (
	dept_id int primary key auto_increment not null,
    dept_name varchar(100) not null,
    location varchar(100)
);

create table Employee (
	emp_id int primary key auto_increment not null,
    emp_name varchar(100) not null,
    gender int default(1),
    birth_date date,
    salary decimal(10,2),
    dept_id int,
    foreign key (dept_id) references Department(dept_id) on update cascade
);

create table Project (
	project_id int primary key auto_increment not null,
    project_name varchar(150) not null,
    emp_id int,
    start_date date default(current_date()),
    end_date date,
    foreign key (emp_id) references Employee(emp_id) 
);

alter table Employee
add column email varchar(100) unique;

alter table Project
modify column project_name varchar(200);

alter table Project
add constraint check_date check (end_date >= start_date);

insert into Department
values
(1, 'IT', 'Ha Noi'),
(2, 'HR', 'HCM'),
(3, 'Marketing', 'Da Nang');

insert into Employee
values
(1, 'Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
(2, 'Tran Thi B', 1, '1990-05-20', 1200, 1, 'b@gmail.com'),
(3, 'Le Minh C', 1, '1990-10-10', 200, 1, 'c@gmail.com'),
(4, 'Pham Thi D', 0, '1990-12-05', 1800, 1, 'd@gmail.com');

insert into Project
values 
(101, 'Website Redesign', 1, '2024-01-01', '2024-06-01'),
(102, 'Recruitment System ', 3, '2024-02-01', '2024-08-01'),
(103, 'Recruitment System ', 4, '2024-03-01', null);

update Employee 
set salary = salary + 200
where dept_id = 1;

update Project
set end_date = '2024-12-31'
where end_date is null;

delete from Project
where start_date < '2024-02-01';

-- select emp_name, email, gender
-- from Employee
-- where gender = case when 1 then 'Nam' else 'Nu' end;

select e.emp_name, e.salary, d.dept_id
from  Department d
inner join Employee e
on e.dept_id = d.dept_id
group by e.emp_name,e.salary,d.dept_id;

select *
from employee
order by salary desc
limit 2;

select d.dept_name, count(e.dept_id) 
from employee e
join department d
on d.dept_id=e.dept_id
group by d.dept_name
having count(e.dept_id)>2;

select *
from employee 
where salary > (select avg(salary) from employee);
