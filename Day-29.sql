CREATE TABLE staff_performance (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary INT,
    sales INT,
    rating DECIMAL(3,1),
    joining_year INT
);

INSERT INTO staff_performance VALUES
(1, 'Asha', 'Sales', 45000, 80000, 4.2, 2022),
(2, 'Vikram', 'IT', 65000, 50000, 4.5, 2021),
(3, 'Mira', 'Sales', 52000, 95000, 4.7, 2020),
(4, 'Dev', 'IT', 70000, 60000, 4.1, 2019),
(5, 'Nisha', 'HR', 40000, 30000, 3.9, 2023),
(6, 'Arjun', 'Sales', 60000, 95000, 4.7, 2021),
(7, 'Kavya', 'IT', 75000, 70000, 4.8, 2018),
(8, 'Rahul', 'HR', 42000, 35000, 4.0, 2022),
(9, 'Isha', 'Sales', 55000, 85000, 4.3, 2020),
(10, 'Manav', 'IT', 68000, 65000, 4.5, 2021);

select * from staff_performance;

-- Q1. Rank employees by salary within each department.
select *,
rank()over(partition by department order by salary desc)as salary_rank
from staff_performance;

-- Q2. Calculate each employee's percentage contribution to total sales.
select *,
round(sales*100.0/sum(sales)over(),2) as sales_pct
from staff_performance;

-- Q3. Find the difference between current and previous employee sales.
select *,
sales - lag(sales)over(order by empl_id)as sales_difference
from staff_performance;

-- Q4. Show the next employee's salary.
select *,
lead(sales)over(order by emp_id)as next_salary
from staff_performance;

-- Q5. Calculate cumulative sales by employee ID.
select *,
sum(sales)over(order by emp_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) as running_sales
from staff_performance;

-- Q6. Find the highest salary in each department.
select *,
max(salary)over(partition by department) as dept_max_salary
from staff_performance;

-- Q7. Divide employees into 4 groups based on rating.
select *,
NTILE(4)over(order by rating desc)as rating_group
from staff_performance;

-- Q8. Calculate the percentage rank of employees by sales.
select *,
percent_rank()over(order by sales desc)as sales_percent_rank
from staff_performance;

-- Q9. Display the first employee's salary in each department.
select *,
first_value(salary)over(partition by department order by salary desc)as high_dept_salary
from staff_performance;

--  Q10. Find the second-highest salary in each department.
SELECT * FROM (
SELECT *,
DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS salary_rank
FROM staff_performance)
AS ranked
WHERE salary_rank = 2;
