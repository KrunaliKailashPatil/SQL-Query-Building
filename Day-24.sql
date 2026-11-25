CREATE TABLE sales_transactions (
    transaction_id INT PRIMARY KEY,
    salesperson VARCHAR(50),
    region VARCHAR(30),
    product VARCHAR(30),
    sales_amount DECIMAL(10,2),
    sales_target DECIMAL(10,2),
    transaction_date DATE
);

INSERT INTO sales_transactions VALUES
(201, 'Amit', 'West', 'Laptop', 55000, 50000, '2025-01-05'),
(202, 'Riya', 'North', 'Mobile', 30000, 40000, '2025-01-08'),
(203, 'Karan', 'West', 'Laptop', 65000, 60000, '2025-01-10'),
(204, 'Neha', 'South', 'Tablet', 25000, 30000, '2025-01-12'),
(205, 'Rohan', 'North', 'Mobile', 45000, 40000, '2025-01-15'),
(206, 'Priya', 'West', 'Mobile', 70000, 65000, '2025-01-18'),
(207, 'Jay', 'South', 'Laptop', 80000, 75000, '2025-01-20'),
(208, 'Sneha', 'East', 'Tablet', 35000, 30000, '2025-01-22'),
(209, 'Raj', 'West', 'Tablet', 40000, 45000, '2025-02-02'),
(210, 'Pooja', 'North', 'Laptop', 90000, 85000, '2025-02-05'),
(211, 'Amit', 'West', 'Mobile', 60000, 50000, '2025-02-08'),
(212, 'Riya', 'North', 'Tablet', 55000, 40000, '2025-02-10'),
(213, 'Karan', 'West', 'Mobile', 75000, 60000, '2025-02-12'),
(214, 'Neha', 'South', 'Laptop', 65000, 60000, '2025-02-15'),
(215, 'Rohan', 'North', 'Tablet', 35000, 40000, '2025-02-18'),
(216, 'Priya', 'West', 'Laptop', 85000, 65000, '2025-03-01'),
(217, 'Jay', 'South', 'Mobile', 95000, 75000, '2025-03-05'),
(218, 'Sneha', 'East', 'Laptop', 60000, 50000, '2025-03-08'),
(219, 'Raj', 'West', 'Mobile', 50000, 45000, '2025-03-12'),
(220, 'Pooja', 'North', 'Tablet', 70000, 85000, '2025-03-15');

select * from sales_transactions;

-- Q1. Rank salespeople based on sales amount within each region
-- Question: Display salesperson, region, sales amount and regional sales rank. Highest sales should receive rank 1.

select salesperson,region,sales_amount,
rank() over (partition by region order by sales_amount desc) as reginoal_rank
from sales_transactions;

-- Q2. Find the top 2 sales transactions in each region
-- Question: Display only the two highest sales transactions from every region.

with ranked_sales as(
select transaction_id,salesperson,region,sales_amount,
row_number() over (partition by region order by sales_amount desc) as each_region
from sales_transactions)

select * from ranked_sales
where each_region <= 2;

-- Q3. Calculate salesperson-wise running total of sales
-- Question: Display every transaction and the cumulative sales amount for each salesperson, ordered by transaction date.

select *,
sum(sales_amount) over (partition by salesperson order by transaction_date,transaction_id rows between UNBOUNDED PRECEDING
and current row ) as running_sales
from sales_transactions;

-- Q4. Compare current sales with previous sales
-- Question: Display each salesperson's current sales and their previous transaction's sales amount.

select *,
lag(sales_amount) over (partition by salesperson order by transaction_date,transaction_id) as previous_date
from sales_transactions;

-- Q5. Calculate sales growth compared with the previous transaction
-- Question: Calculate the difference between current sales and previous sales for each salesperson.

select transaction_date,salesperson,sales_amount,sales_amount - 
lag(sales_amount) over (partition by salesperson order by transaction_id,transaction_date) as sales_difference
from sales_transactions;

-- Q6. Find the average of the current and previous two transactions
-- Question: Calculate a 3-transaction moving average for each salesperson.

select *,
avg(sales_amount) over (partition by salesperson order by transaction_date,transaction_id rows between 2 preceding and current row) as moving_avg
from sales_transactions;

-- Q7. Find each salesperson's highest sales transaction
-- Question: Display salesperson, sales amount and the highest transaction amount made by that salesperson.

select *,
max(sales_amount) over (partition by salesperson) as highest_sales
from sales_transactions;

-- Q8. Display the first and last transaction amount of each salesperson
-- Question: Show the earliest and latest transaction sales amount for each salesperson.

select *,
first_value(sales_amount) over (partition by transaction_id,transaction_date order by transaction_date) as first_value,
last_value(sales_amount) over (partition by salesperson order by transaction_id,transaction_date
rows between UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) as last_value
from sales_transactions;

-- Q9. Divide sales transactions into 4 performance groups
-- Question: Divide all transactions into four groups based on sales amount, from highest to lowest.

select salesperson,sales_amount,NTILE(4) over (order by sales_amount desc) as performance_group
from sales_transactions;

-- Q10. Find sales transactions that exceeded the average sales of their region
-- Question: Display transactions where the sales amount is greater than the average sales amount of that region.

with regional_sales as(
select *,
avg(sales_amount) over (partition by region) as avg_region_sales
from sales_transactions)

select * from regional_sales
where sales_amount > avg_region_sales;
