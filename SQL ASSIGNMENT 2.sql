create database employee;

use employee;

CREATE TABLE departments (
    department_id INT,
    department_name VARCHAR(30));

CREATE TABLE location (
    location_id INT,
    location VARCHAR(100));

CREATE TABLE employees (
    employee_id INT,
    employee_name VARCHAR(50),
    gender varchar(1),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2));
    
    insert into employees
 (employee_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary
) VALUES
(101, 'Aarav Sharma', 'M', 29, '2018-03-15', 'Data Analyst', 1, 10, 75000.00),
(102, 'Priya Reddy', 'F', 34, '2011-07-01', 'Senior Project Manager', 2, 10, 115000.50),
(103, 'Rohan Verma', 'M', 24, '2024-01-10', 'Data Analyst', 1, 20, 58000.00),
(104, 'Ananya Iyer', 'F', 41, '2010-11-20', 'HR Director', 4, 10, 130000.00),
(105, 'Vikram Patel', 'M', 27, '2023-06-12', 'UI/UX Designer', 3, 30, 68500.75),
(106, 'Sneha Nair', 'F', 31, '2014-09-05', 'Marketing Specialist', 5, 20, 62000.00),
(107, 'Karthik Rao', 'M', 38, '2016-01-18', 'Junior Accountant', 6, 10, 105000.00),
(108, 'Meera Joshi', 'F', 22, '2025-02-01', 'Junior Accountant', 6, 30, 45000.00),
(109, 'Siddharth Malhotra', 'M', 45, '2016-08-30', 'Operations Head', 7, 20, 142000.25),
(110, 'Kavya Menon', 'F', 26, '2025-2-21', 'QA Tester', 1, 30, 52000.00);

INSERT INTO departments (department_id, department_name) VALUES
(1, 'Data Analyst'),
(2, 'Senior Project Manager'),
(3, 'UI/UX Designer'),
(4, 'HR Director'),
(5, 'Marketing Specialist'),
(6, 'Junior Accountant'),
(7, 'Operations');

INSERT INTO location (location_id, location) VALUES
(10, 'Hyderabad'),
(20, 'Bengaluru'),
(30, 'Mumbai');

insert into employees
 (employee_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary
)values
(111, 'Hasyathi Rao', 'F', 29, '2024-03-15', NULL,1, 20, 55000.00);

--DISTINCT VALUES
select distinct(salary) from employees;

--ALIAS (AS):
Select age as employee_age,
salary as employee_salary from employees; 

--WHERE CLAUSE & OPERATORS:
 select * from employees where salary>50000 and hire_date<'2016-01-01';
 Select * from employees where designation is null;

--ORDER BY 
 Select * from employees order by salary desc;     
 Select * from employees order by department_id asc;

--LIMIT:
 Select * from employees where hire_date='2018-1-1' limit 5; 
  
-- AGGREGATE FUNCTIONS:
Select department_id, sum(salary) from employees group by department_id;  
Select min(age) from employees;

--GROUP BY:
Select  location_id, max(salary) from employees group by  location_id;
Select designation, avg(salary) from employees group by designation having designation='data analyst';

--HAVING:
Select department_id, count(employee_id) from employees group by department_id having count(employee_id)<3;
Select location_id, avg(age)from employees where gender='f' group by  location_id having avg(age)<30 ;


insert into employees
 (employee_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary
)values
(112, null, 'm', 32, '2025-03-11','data analyst',1, 30, 58000.00),
(113, 'madav rao', 'm', 42, '2022-01-01','scientist',8, 20, 48000.00);

    

 --INNER JOIN:
SELECT e.employee_name, e.designation, d.department_name
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id;
    
   
--LEFT JOIN:  
SELECT d.department_name, count(e.employee_id) as total_employees
FROM departments d
left JOIN employees e
    ON d.department_id = e.department_id
    group by d.department_name;
    
--Right JOIN:  
SELECT e.employee_name, l.location 
FROM location l
RIGHT JOIN employees e
    ON l.location_id = e.location_id;

 --CROSS JOIN
SELECT d.department_name,l.location
FROM departments d
CROSS JOIN location l;

--SELF JOIN
SELECT e.employee_name as employee,
l.location as location
FROM employees e
left JOIN location l
    ON e.location_id = l.location_id;


--Windows function
select employee_name,salary, rank() over(order by salary) as Rank_ from employees;
select employee_name,department_id,salary, dense_rank() over(partition by department_id order by salary) as denserank from employees;
select employee_name,department_id,salary,sum(salary) over(partition by department_id order by salary) as total_salary from employees;


Select * from employees;
 







