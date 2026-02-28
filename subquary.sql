create database HR_salesDB;
use HR_salesDB ;
create table Employee(
emp_id int primary key,
name varchar(50),
department_id varchar(50),
salary int
);


insert into  Employee values
(101,'Abhishek','D01',62000),
(102, 'Shubham', 'D01', 58000),
(103, 'Priya', 'D02', 67000),
(104, 'Rohit', 'D02', 64000),
(105, 'Neha', 'D03', 72000),
(106, 'Aman', 'D03', 55000),
(107, 'Ravi', 'D04', 60000),
(108, 'Sneha', 'D04', 75000),
(109, 'Kiran', 'D05', 70000),
(110, 'Tanuja', 'D05', 65000);



create table Department(
department_id varchar(50),
department_name varchar(50),
location varchar(50)
);

INSERT INTO Department VALUES
('D01', 'Sales', 'Mumbai'),
('D02', 'Marketing', 'Delhi'),
('D03', 'Finance', 'Pune'),
('D04', 'HR', 'Bengaluru'),
('D05', 'IT', 'Hyderabad');


create table sales(
sale_id int primary key,
emp_id int,
sale_amount int,
sale_date date
);

INSERT INTO Sales VALUES
(201, 101, 4500, '2025-01-05'),
(202, 102, 7800, '2025-01-10'),
(203, 103, 6700, '2025-01-14'),
(204, 104, 12000, '2025-01-20'),
(205, 105, 9800, '2025-02-02'),
(206, 106, 10500, '2025-02-05'),
(207, 107, 3200, '2025-02-09'),
(208, 108, 5100, '2025-02-15'),
(209, 109, 3900, '2025-02-20'),
(210, 110, 7200, '2025-03-01');

select * from Employee;

                                      --  ANS PART
-- Q 1 Retrieve the names of employees who earn more than the average salary of all employees.-- 

select name from employee
where salary> (select avg(salary) from employee);



-- Q2 Find the employees who belong to the department with the highest average salary.
select name 
from employee
where department_id=(
select department_id
from employee
group by department_id
order by avg(salary) desc
limit 1
);



-- Q3 List all employees who have made at least one sale
select distinct e.name
from employee e
where e.emp_id in (select emp_id from sales);





-- Q4 Find the employee with the highest sale amount.

select e.name,s.sale_amount
from Employee e
Join sales s on e.emp_id =s.emp_id
where s.sale_amount=(select max(sale_amount) from sales);


-- --Retrieve the names of employees whose salaries are higher than Shubham’s salary.
select name
from employee
where salary >(
select salary
from employee
where name ='Shubham'
);



-- Q6 Find employees who work in the same department as Abhishek.

SELECT name
FROM Employee
WHERE department_id = (
    SELECT department_id
    FROM Employee
    WHERE name = 'Abhishek'
)
AND name <> 'Abhishek';



-- Q7 List departments that have at least one employee earning more than ₹60,000.

SELECT DISTINCT d.department_name
FROM Department d
JOIN Employee e ON d.department_id = e.department_id
WHERE e.salary > 60000;




-- Find the department name of the employee who made the highest sale.
SELECT d.department_name
FROM Department d
JOIN Employee e ON d.department_id = e.department_id
JOIN Sales s ON e.emp_id = s.emp_id
WHERE s.sale_amount = (SELECT MAX(sale_amount) FROM Sales);


-- Retrieve employees who have made sales greater than the average sale amount.-- 
SELECT DISTINCT e.name, s.sale_amount
FROM Employee e
JOIN Sales s ON e.emp_id = s.emp_id
WHERE s.sale_amount > (SELECT AVG(sale_amount) FROM Sales);



-- Find the total sales made by employees who earn more than the average salary.
SELECT SUM(s.sale_amount) AS total_sales
FROM Sales s
JOIN Employee e ON s.emp_id = e.emp_id
WHERE e.salary > (SELECT AVG(salary) FROM Employee);


-- Find employees who have not made any sales.-- 
SELECT name
FROM Employee
WHERE emp_id NOT IN (SELECT emp_id FROM Sales);



-- Q12: List departments where the average salary is above ₹55,000
SELECT d.department_name
FROM Department d
JOIN Employee e ON d.department_id = e.department_id
GROUP BY d.department_name
HAVING AVG(e.salary) > 55000;



-- Q13: Retrieve department names where the total sales exceed ₹10,000
SELECT d.department_name
FROM Department d
JOIN Employee e ON d.department_id = e.department_id
JOIN Sales s ON e.emp_id = s.emp_id
GROUP BY d.department_name
HAVING SUM(s.sale_amount) > 10000;



-- Q14: Find the employee who has made the second-highest sale-- 

SELECT e.name, s.sale_amount
FROM Employee e
JOIN Sales s ON e.emp_id = s.emp_id
ORDER BY s.sale_amount DESC
LIMIT 1 OFFSET 1;




-- Q15: Retrieve the names of employees whose salary is greater than the highest sale amount recorded-- 
SELECT name, salary
FROM Employee
WHERE salary > (SELECT MAX(sale_amount) FROM Sales);
