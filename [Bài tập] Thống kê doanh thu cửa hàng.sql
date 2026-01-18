CREATE TABLE Orders (
id SERIAL PRIMARY KEY,
customer_id INT,
order_date DATE,
total_amount NUMERIC(10,2)
);
INSERT INTO Orders (customer_id, order_date, total_amount)
VALUES
(1, '2025-01-10', 150000.00),
(2, '2025-01-12', 320000.50),
(1, '2025-01-15', 98000.00),
(3, '2025-01-18', 450000.00),
(2, '2025-01-20', 210000.00);

select
	sum(total_amount) as total_revenue,
	count(*) as total_orders,
	avg(total_amount) as average_order_value
from orders

select
extract(year from order_date) as order_year,
sum(total_amount) as total_revenue
from orders
group by extract(year from order_date)
order by order_year;

select
extract(year from order_date) as order_year,
sum(total_amount) as total_revenue
from orders
group by extract(year from order_date)
having sum(total_amount) > 150000
order by order_year;


select * from orders
order by total_amount desc
limit 5





