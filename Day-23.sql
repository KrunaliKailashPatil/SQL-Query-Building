CREATE TABLE emp_performance (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    city VARCHAR(30),
    salary INT,
    experience INT,
    performance_score INT,
    joining_date DATE
);

INSERT INTO emp_performance VALUES
(101,'Amit','IT','Pune',45000,2,78,'2022-01-10'),
(102,'Riya','HR','Mumbai',35000,3,85,'2021-03-15'),
(103,'Karan','IT','Pune',65000,5,92,'2019-06-20'),
(104,'Neha','Finance','Surat',55000,4,88,'2020-02-12'),
(105,'Rohan','Sales','Mumbai',30000,1,70,'2023-08-01'),
(106,'Priya','IT','Ahmedabad',75000,7,95,'2018-04-18'),
(107,'Jay','HR','Pune',40000,4,82,'2020-09-25'),
(108,'Sneha','Finance','Surat',60000,6,90,'2019-11-11'),
(109,'Raj','Sales','Pune',38000,2,75,'2022-07-05'),
(110,'Pooja','IT','Mumbai',80000,8,98,'2017-05-14'),
(111,'Mehul','Sales','Ahmedabad',42000,3,85,'2021-12-09'),
(112,'Anjali','HR','Surat',48000,5,92,'2019-08-22'),
(113,'Vikas','Finance','Pune',52000,4,78,'2020-10-10'),
(114,'Komal','IT','Surat',70000,6,92,'2018-12-01'),
(115,'Nikhil','Sales','Mumbai',45000,5,88,'2019-04-05'),
(116,'Sonal','HR','Ahmedabad',50000,6,95,'2018-07-19'),
(117,'Rahul','Finance','Mumbai',58000,3,82,'2021-06-15'),
(118,'Divya','IT','Pune',62000,5,90,'2019-09-30'),
(119,'Harsh','Sales','Surat',35000,2,75,'2022-11-20'),
(120,'Mansi','HR','Pune',43000,4,88,'2020-05-25');

SELECT * FROM emp_performance;

-- Q1. Display all employees with a unique row number based on salary in descending order.
select emp_name,salary,
ROW_NUMBER() over (order by salary desc) as row_num
from emp_performance;

-- Q2. Rank all employees according to their salary in descending order.
select emp_name, salary,
rank() over(order by salary desc) as rank_num
from emp_performance;

-- Q3. Find the dense rank of employees based on performance score.
select emp_name,performance_score ,
dense_rank() over (order by performance_score desc) as performance_rank
from emp_performance;

-- Q4. Display department-wise employee row numbers based on salary.
select emp_name,department,
ROW_NUMBER() over (partition by department order by salary desc) as dept_row_num
from emp_performance;

-- Q5. Find the department-wise salary rank.
select emp_name,department,salary,
rank() over (partition by department order by salary desc) as salary_rank
from emp_performance;

-- Q6. Calculate the total salary of all employees and display it with every employee.
select emp_name,salary,
sum(salary) over () as total_salary
from emp_performance;

-- Q7. Calculate the average salary department-wise.
select emp_name,salary,department,
avg(salary) over(partition by department) as dept_avg_salary
from emp_performance;

-- Q8. Display the maximum salary in each department.
select emp_name,department,salary,
max(salary) over(partition by department) as dept_max_salary
from emp_performance;

-- Q9. Display the minimum salary in each city.
select emp_name,city,salary,
min(salary) over(partition by city) as city_min_salary
from emp_performance;

-- Q10. Calculate the running total of salaries based on employee ID.
select emp_id,emp_name,salary,
sum(salary) over (order by emp_id rows between UNBOUNDED PRECEDING AND CURRENT ROW) as running_total
from emp_performance;

-- Q11. Find the top 2 highest-paid employees from each department.

with ranked_emp as(
select emp_name,department,salary,
ROW_NUMBER() over (partition by department order by salary desc) as dept_salary
from emp_performance)
select * from ranked_emp
where dept_salary <= 2;

-- Q12. Find the second-highest salary in each department.

with salary_rank as (
select emp_name,department,salary,
dense_rank() over (partition by department order by salary desc) as dept_salary
from emp_performance)
select * from salary_rank
where dept_salary = 2;

-- Q13. Display each employee's salary and the previous employee's salary based on joining date.
select emp_name,joining_date,salary,
lag(salary) over (order by joining_date) as previous_date
from emp_performance;

-- Q14. Display each employee's salary and the next employee's salary based on joining date.
select emp_name,joining_date,salary,
lead(salary) over (order by joining_date) as next_salary
from emp_performance;

-- Q15. Calculate the salary difference between the current employee and previous employee based on joining date.
select emp_name, salary,
salary - lag(salary) over (order by joining_date) as salary_difference
from emp_performance;

-- Q16. Divide all employees into 4 salary groups.
select emp_name,salary,
NTILE(4) over (order by salary desc) as salary_group
from emp_performance;

-- Q17. Find employees whose salary is greater than their department's average salary.
with greater_salary as(
select emp_name,salary,department,
avg(salary) over (partition by department) as avg_salary
from emp_performance)
select * from greater_salary
where salary > avg_salary;

-- Q18. Display the first employee in each department based on joining date.
select emp_name,department,joining_date,
first_value(emp_name) over (partition by department order by joining_date) as first_joining_emp
from emp_performance;

-- Q19. Find the highest performance score in each department and display it beside every employee.
select emp_name,department,performance_score,
max(performance_score) over (partition by department) as highest_performance
from emp_performance;

-- Q20. Find employees who have the same performance score as another employee in the same department.
with score_date as(
select emp_name,department,performance_score,
count(*) over (partition by department,performance_score) as score_count
from emp_performance)
select * from score_date
where score_count > 1;

