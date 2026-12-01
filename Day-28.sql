CREATE TABLE employee_ranking (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    city VARCHAR(30),
    salary INT,
    performance_score INT,
    experience INT
);

INSERT INTO employee_ranking VALUES
(1, 'Amit', 'IT', 'Pune', 45000, 85, 2),
(2, 'Riya', 'HR', 'Mumbai', 35000, 78, 3),
(3, 'Karan', 'IT', 'Pune', 65000, 92, 5),
(4, 'Neha', 'Finance', 'Surat', 55000, 88, 4),
(5, 'Rohan', 'IT', 'Mumbai', 65000, 92, 6),
(6, 'Priya', 'HR', 'Pune', 40000, 82, 3),
(7, 'Jay', 'Finance', 'Surat', 75000, 95, 7),
(8, 'Sneha', 'IT', 'Mumbai', 50000, 85, 4),
(9, 'Raj', 'Finance', 'Pune', 55000, 88, 5),
(10, 'Pooja', 'HR', 'Mumbai', 45000, 90, 4);

select * from employee_ranking;

-- Q1. Question: Assign a unique row number to employees, starting with the highest salary.
select *,
row_number()over(order by salary desc) as orderwise_salary
from employee_ranking;

-- Q2. Question: Rank employees according to salary from highest to lowest.
select *,
rank()over(order by salary desc) as rank_of_salary
from employee_ranking;

-- Q3. Question: Rank employees by salary without skipping ranks after ties.
select *,
dense_rank()over(order by salary desc)as unique_rank
from employee_ranking;

-- Q4. Question: Find the performance rank of every employee, highest score first.
select *,
rank()over(order by performance_score desc)as highest_score
from employee_ranking;

-- Q5. Question: Rank employees based on experience, from highest to lowest.
select *,
rank()over(order by experience desc) as highest_experience
from employee_ranking;

-- Q6. Question: Assign a separate row number to employees in each department, based on salary.
select *,
dense_rank()over(partition by department order by salary desc) as each_dept
from employee_ranking;

--Q7. Question: Find the salary rank of employees within their department.
select *,
rank()over(partition by department order by salary desc) as dept_rank
from employee_ranking;

-- Q8. Question: Rank employees by performance score within their department.
select *,
rank()over(partition by department order by performance_score desc) as dept_performance_rank
from employee_ranking;

-- Q9. Question: Divide employees into 3 groups based on salary, highest first.
select *,
 NTILE(3)over(order by salary desc) as salary_group
 from employee_ranking;

 -- Q10. Question: Rank employees first by performance score and then by salary.
 select *,
 rank()over(order by performance_score desc,salary desc) as final_rank
 from employee_ranking;