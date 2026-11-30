CREATE TABLE product_orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    product VARCHAR(50),
    category VARCHAR(30),
    quantity INT,
    price DECIMAL(10,2)
);

INSERT INTO product_orders VALUES
(101, 'Amit', 'Laptop', 'Electronics', 2, 55000),
(102, 'Riya', 'Mouse', 'Electronics', 5, 800),
(103, 'Karan', 'Chair', 'Furniture', 3, 2500),
(104, 'Neha', 'Table', 'Furniture', 1, 6000),
(105, 'Rohan', 'Keyboard', 'Electronics', 4, 1500),
(106, 'Priya', 'Sofa', 'Furniture', 2, 18000),
(107, 'Jay', 'Monitor', 'Electronics', 2, 12000),
(108, 'Sneha', 'Desk', 'Furniture', 3, 4500),
(109, 'Raj', 'Printer', 'Electronics', 1, 9000),
(110, 'Pooja', 'Cupboard', 'Furniture', 1, 10000);

select * from product_orders;

-- Q1. Question: Display each order and the total quantity of all orders.
select *,
sum(quantity)over()as total_quantity
from product_orders;

-- Q2. Question: Display each product and the average price of all products.
select *,
avg(price)over()as avg_price
from product_orders;

-- Q3. Question: Display each product and the highest price in the table.
select *,
max(price)over()as highest_price
from product_orders;

-- Q4. Question: Display each product and the lowest price in the table.
select *,
min(price)over()as lowest_price
from product_orders;

-- Q5. Question: Display each order and the number of orders in its category.
select *,
count(*)over(partition by category)as category_order_count
from product_orders;

-- Q6. Question: Display each product and the total quantity ordered in its category.
select *,
sum(quantity)over(partition by category)as category_total_quantity
from product_orders;

-- Q7. Question: Display each product and the average price of its category.
select *,
avg(price)over(partition by category)as category_total_quantity
from product_orders;

-- Q8. Question: Assign a row number to each order according to order_id.
select *,
row_number()over(order by order_id) as row_number
from product_orders;

-- Q9. Question: Display the current order quantity and the previous order quantity.
select *,
lag(quantity)over(order by order_id)as previous_quantity
from product_orders;

-- Q10. Question: Display the current order quantity and the next order quantity.
select *,
lead(quantity)over(order by order_id)as next_quantity
from product_orders;