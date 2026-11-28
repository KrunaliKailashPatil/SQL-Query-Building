CREATE TABLE emp_sales (
    sale_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(30),
    city VARCHAR(30),
    sales_amount DECIMAL(10,2),
    sale_date DATE
);

INSERT INTO emp_sales VALUES
(1, 'Amit', 'Sales', 'Pune', 25000, '2025-01-05'),
(2, 'Riya', 'Marketing', 'Mumbai', 18000, '2025-01-08'),
(3, 'Karan', 'Sales', 'Pune', 32000, '2025-01-10'),
(4, 'Neha', 'HR', 'Surat', 15000, '2025-01-12'),
(5, 'Rohan', 'Sales', 'Mumbai', 28000, '2025-01-15'),
(6, 'Priya', 'Marketing', 'Pune', 22000, '2025-01-18'),
(7, 'Jay', 'Sales', 'Surat', 40000, '2025-01-20'),
(8, 'Sneha', 'HR', 'Mumbai', 17000, '2025-01-22'),
(9, 'Raj', 'Marketing', 'Pune', 26000, '2025-02-02'),
(10, 'Pooja', 'Sales', 'Mumbai', 35000, '2025-02-05');

select * from emp_sales;

-- Q1.Question: Assign a unique row number to each employee based on sale_id.
select *,
row_number()over(order by sale_id) as row_num
from emp_sales;

-- Q2.Question: Rank employees according to sales amount, highest first.
select *,
rank()over(order by sales_amount desc) as sales_rank
from emp_sales;

-- Q3.Question: Find the dense rank of employees based on sales amount.
select *,
dense_rank()over(order by sales_amount desc) as rank_sales
from emp_sales;

-- Q4. Display each employee's sales and the total sales of all employees.
select *,
sum(sales_amount)over() as total_sales
from emp_sales;

-- Q5.Display each employee's sales and the average sales of all employees.
select *,
avg(sales_amount)over() as avg_sales
from emp_sales;

-- Q6.Display the previous employee's sales amount according to sale_id.
select *,
lag(sales_amount)over(order by sale_id) as previous_sales
from emp_sales;

-- Q7.Display the next employee's sales amount according to sale_id.
select *,
lead(sales_amount)over(order by sale_id) as next_sales
from emp_sales;

-- Q8.Divide employees into 3 groups based on sales amount, highest first.
select *,
NTILE(3)over(order by sales_amount desc) as sales_group
from emp_sales;

-- Q9.Display the first sales amount according to sale date for every row.
select *,
first_value(sales_amount)over(order by sale_date) as first_sale
from emp_sales;

--Q10.Display the last sales amount according to sale date for every row.
select *,
last_value(sales_amount)over(order by sale_date ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) as last_sale
from emp_sales;