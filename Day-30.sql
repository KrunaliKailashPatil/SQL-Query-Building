CREATE TABLE emps (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    city VARCHAR(30),
    salary INT
);

CREATE TABLE sale (
    sale_id INT PRIMARY KEY,
    emp_id INT,
    product VARCHAR(50),
    sales_amount DECIMAL(10,2),
    sale_date DATE
);

INSERT INTO emps VALUES
(1, 'Amit', 'IT', 'Pune', 50000),
(2, 'Riya', 'HR', 'Mumbai', 35000),
(3, 'Karan', 'IT', 'Pune', 65000),
(4, 'Neha', 'Finance', 'Surat', 55000),
(5, 'Rohan', 'Sales', 'Mumbai', 45000),
(6, 'Priya', 'IT', 'Pune', 70000),
(7, 'Jay', 'Sales', 'Surat', 40000),
(8, 'Sneha', 'HR', 'Mumbai', 38000);

INSERT INTO sale VALUES
(101, 1, 'Laptop', 55000, '2025-01-05'),
(102, 2, 'Mouse', 1500, '2025-01-08'),
(103, 3, 'Laptop', 65000, '2025-01-10'),
(104, 4, 'Keyboard', 2500, '2025-01-12'),
(105, 5, 'Monitor', 18000, '2025-01-15'),
(106, 6, 'Laptop', 70000, '2025-02-01'),
(107, 7, 'Mouse', 2000, '2025-02-05'),
(108, 8, 'Keyboard', 3000, '2025-02-10');

-- Q1. Avoid using SELECT *
-- Question: Display only employee name, department, and salary instead of retrieving every column.
select emp_name,department,salary
from emps;

-- Q2. Optimize a WHERE condition
-- Question: Find employees earning more than ₹50,000.
select * from emps
where salary > 50000;

-- Q3. Optimize filtering with an index
-- Question: Create an index on the salary column to help salary-based searches.
create index idxx_salary
on emps(salary);

select emp_name,salary
from emps
where salary = 65000;

-- Q4. Optimize a JOIN
-- Question: Display employee names and their sales amounts.
select e.emp_name,s.sales_amount
from emps e inner join sale s
on e.emp_id=s.emo_id;

-- Q5. Replace a subquery with a JOIN
-- Question: Find employees who have made sales.
select distinct e.emp_name
from emps e inner join sale s
on e.emp_id=s.emp_id;

-- Q6. Use EXISTS to check matching records
-- Question: Find employees who have at least one sales record.
select e.emp_name
from emps e
where EXISTS (
    select 1
    from sale s
    where s.emp_id = e.emp_id);

-- Q7. Optimize date filtering
-- Question: Find sales made during January 2025.
select product,sale_date
from sale
where sale_date >= '2025-01-01' and sale_date <= '2025-01-31';

-- Q8. Optimize GROUP BY
-- Question: Calculate total sales for each employee.
select emp_id,sum(sales_amount) as total
from sale
group by emp_id;

-- Q9. Optimize sorting with TOP
-- Question: Find the three highest-paid employees.
select TOP 3 emp_name,salary
from emps
order by salary desc;

-- Q10. Analyze query performance
-- Question: Check the execution plan for this query and identify whether an index is used.
select * from emps
where salary > 50000
order by salary desc;

SET STATISTICS IO ON;
SET STATISTICS TIME ON;