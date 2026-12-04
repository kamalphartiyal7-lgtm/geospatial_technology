CREATE DATABASE advanced_sql_test;

USE advanced_sql_test;

CREATE TABLE customers (
    customer_id INT,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    state VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    signup_date DATE
);

INSERT INTO customers VALUES
(101, 'Aarav', 'Delhi', 'Delhi', 28, 'Male', '2022-01-15'),
(102, 'Priya', 'Mumbai', 'Maharashtra', 32, 'Female', '2021-05-20'),
(103, 'Rahul', 'Bangalore', 'Karnataka', 25, 'Male', '2023-03-12'),
(104, 'Sneha', 'Delhi', 'Delhi', 29, 'Female', '2022-07-10'),
(105, 'Vikram', 'Pune', 'Maharashtra', 41, 'Male', '2020-11-18'),
(106, 'Ananya', 'Chennai', 'Tamil Nadu', 27, 'Female', '2023-01-05'),
(107, 'Rohan', 'Bangalore', 'Karnataka', 35, 'Male', '2021-09-25'),
(108, 'Neha', 'Hyderabad', 'Telangana', 30, 'Female', '2022-04-17'),
(109, 'Karan', 'Mumbai', 'Maharashtra', 24, 'Male', '2024-02-01'),
(110, 'Isha', 'Delhi', 'Delhi', 38, 'Female', '2020-06-15'),
(111, 'Aditya', 'Pune', 'Maharashtra', 26, 'Male', '2023-08-22'),
(112, 'Meera', 'Chennai', 'Tamil Nadu', 34, 'Female', '2021-12-11'),
(113, 'Arjun', 'Hyderabad', 'Telangana', 31, 'Male', '2022-10-09'),
(114, 'Kavya', 'Bangalore', 'Karnataka', 23, 'Female', '2024-01-19'),
(115, 'Manish', 'Mumbai', 'Maharashtra', 45, 'Male', '2019-08-30');

CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    subcategory VARCHAR(50),
    price DECIMAL(10,2),
    cost_price DECIMAL(10,2)
);

INSERT INTO products VALUES
(201, 'Laptop Pro', 'Electronics', 'Laptop', 75000, 60000),
(202, 'Smartphone X', 'Electronics', 'Mobile', 45000, 35000),
(203, 'Wireless Headphones', 'Electronics', 'Audio', 5000, 3200),
(204, 'Running Shoes', 'Fashion', 'Footwear', 4000, 2500),
(205, 'Denim Jeans', 'Fashion', 'Clothing', 3000, 1800),
(206, 'Office Chair', 'Furniture', 'Chair', 12000, 8500),
(207, 'Study Table', 'Furniture', 'Table', 15000, 10000),
(208, 'Coffee Maker', 'Appliances', 'Kitchen', 8000, 5500),
(209, 'Air Fryer', 'Appliances', 'Kitchen', 10000, 7000),
(210, 'Smart Watch', 'Electronics', 'Wearable', 7000, 4500),
(211, 'Backpack', 'Fashion', 'Bags', 2500, 1500),
(212, 'Bluetooth Speaker', 'Electronics', 'Audio', 6000, 4000);

CREATE TABLE orders (
    order_id INT,
    customer_id INT,
    product_id INT,
    order_date DATE,
    quantity INT,
    discount DECIMAL(5,2),
    payment_method VARCHAR(20),
    order_status VARCHAR(20)
);

INSERT INTO orders VALUES
(1001,101,201,'2024-01-10',1,5,'UPI','Delivered'),
(1002,102,202,'2024-01-12',2,10,'Card','Delivered'),
(1003,103,204,'2024-01-15',2,5,'UPI','Delivered'),
(1004,104,205,'2024-01-18',3,10,'Card','Delivered'),
(1005,105,206,'2024-01-20',1,0,'Cash','Delivered'),
(1006,106,208,'2024-01-25',2,5,'UPI','Cancelled'),
(1007,107,201,'2024-02-02',1,8,'Card','Delivered'),
(1008,108,210,'2024-02-05',2,5,'UPI','Delivered'),
(1009,109,203,'2024-02-10',3,0,'Card','Delivered'),
(1010,110,207,'2024-02-15',1,10,'UPI','Delivered'),
(1011,111,209,'2024-02-20',2,5,'Card','Delivered'),
(1012,112,211,'2024-02-25',4,10,'UPI','Delivered'),
(1013,113,202,'2024-03-01',1,5,'Card','Delivered'),
(1014,114,204,'2024-03-05',3,10,'UPI','Delivered'),
(1015,115,201,'2024-03-10',2,15,'Card','Delivered'),
(1016,101,203,'2024-03-15',2,5,'UPI','Delivered'),
(1017,102,210,'2024-03-20',1,0,'Card','Delivered'),
(1018,103,205,'2024-03-25',2,5,'UPI','Delivered'),
(1019,104,208,'2024-04-01',1,10,'Card','Delivered'),
(1020,105,209,'2024-04-05',1,5,'UPI','Delivered'),
(1021,106,212,'2024-04-10',2,5,'UPI','Delivered'),
(1022,107,206,'2024-04-15',1,0,'Card','Delivered'),
(1023,108,201,'2024-04-20',1,10,'UPI','Delivered'),
(1024,109,211,'2024-04-25',2,5,'Card','Delivered'),
(1025,110,202,'2024-05-01',1,10,'UPI','Cancelled'),
(1026,111,204,'2024-05-05',2,0,'Card','Delivered'),
(1027,112,207,'2024-05-10',1,5,'UPI','Delivered'),
(1028,113,210,'2024-05-15',2,10,'Card','Delivered'),
(1029,114,203,'2024-05-20',2,5,'UPI','Delivered'),
(1030,115,201,'2024-05-25',1,10,'Card','Delivered'),
(1031,101,209,'2024-06-01',1,5,'UPI','Delivered'),
(1032,102,206,'2024-06-05',2,10,'Card','Delivered'),
(1033,103,212,'2024-06-10',1,0,'UPI','Delivered'),
(1034,104,201,'2024-06-15',1,5,'Card','Delivered'),
(1035,105,202,'2024-06-20',1,10,'UPI','Delivered'),
(1036,106,210,'2024-06-25',2,5,'Card','Delivered'),
(1037,107,205,'2024-07-01',3,10,'UPI','Delivered'),
(1038,108,208,'2024-07-05',1,5,'Card','Delivered'),
(1039,109,203,'2024-07-10',2,0,'UPI','Delivered'),
(1040,110,211,'2024-07-15',3,10,'Card','Delivered'),
(1041,111,201,'2024-07-20',1,5,'UPI','Delivered'),
(1042,112,202,'2024-07-25',1,10,'Card','Delivered'),
(1043,113,206,'2024-08-01',2,5,'UPI','Delivered'),
(1044,114,209,'2024-08-05',1,0,'Card','Delivered'),
(1045,115,210,'2024-08-10',2,10,'UPI','Delivered');







-- Q1
-- Find the top 5 customers based on total spending.
select customers.customer_name,sum(products.price) from customers
join orders on customers.customer_id=orders.customer_id
join products on orders.product_id=products.product_id
group by customers.customer_name
order by sum(products.price) desc
limit 5;

-- Q2
-- Find customers who have never placed an order.
SELECT *
FROM customers
WHERE products.product_id NOT IN (
    SELECT orders.product_id
    FROM orders 
);


-- Q3
-- Find the product with the highest price in each category.
with por as 
(select product_name,category, sum(cost_price) as cost,
rank () over( partition by category order by sum(cost_price) ) as "rnk"
from products
group by product_name,category)
select product_name,category,cost from por
where "rnk" = 1
;

with cte_products as ( select product_name,category, max(product_id) from products
group by product_name,category)
select * from cte_products;






-- Q4
-- Calculate total revenue for each city and classify the city as:
-- •	High Revenue → ≥ ₹100,000 
-- •	Medium Revenue → ₹50,000–₹99,999 
-- •	Low Revenue → < ₹50,000 

select c.city, sum(p.cost_price),
case
when sum(p.cost_price) >=100000 then "high revenue"
when sum(p.cost_price) between 50000 and 99999 then "medium revenue"
when sum(p.cost_price) < 50000 then "low revenue"
end as "classify city"
from customers c
join orders on c.customer_id=orders.customer_id
join products p on orders.product_id=p.product_id
group by c.city;



-- Q5
-- Find products whose price is greater than the average price of their category.

with cte as (select product_name as cus_name,price from products)
select cus_name,price from cte
where price> (select avg(price) from cte);




-- Q6
-- Find the second-highest spending customer.
select customers.customer_name,sum(products.price) from customers
join orders on customers.customer_id=orders.customer_id
join products on orders.product_id=products.product_id
group by customers.customer_name
order by sum(products.price)
limit 1 offset 1;



-- Q7
-- Find total revenue generated by each product category.
select category, sum(cost_price) as revenue
from  products
group by category;



-- Q8
-- Find customers who have purchased products from at least 3 different categories.
-- select customer_id,
-- count(case when products.category="Electrioncs" then orders.order_id else 0 end ) as electrio,
-- count(case when products.category="";
 with cte as (
select customers.customer_name as nme, products.category as ctg,count(orders.order_id) as ord_cnt from customers
join orders on customers.customer_id=orders.customer_id
join products on orders.product_id=products.product_id
group by customers.customer_name, products.category )
select nme,ctg ,ord_cnt
from cte
where ord_cnt >2;


-- Q9
-- Calculate each customer's total spending and assign:
-- •	VIP → ≥ ₹100,000 
-- •	Premium → ₹50,000–₹99,999 
-- •	Regular → ₹20,000–₹49,999 
-- •	Low Value → < ₹20,000 

select c.customer_name, sum(p.cost_price),
case
when sum(p.cost_price) >=100000 then "Vip"
when sum(p.cost_price) between 50000 and 99999 then "premium"
when sum(p.cost_price)between 20000 and 49999 then "regular"
else "low_value"
end as "classify city"
from customers c
join orders on c.customer_id=orders.customer_id
join products p on orders.product_id=p.product_id
group by c.customer_name;



-- Q10
-- Find the highest-spending customer from each city.

with cus as 
(select  c.customer_name,c.city,sum(p.cost_price) as cost_price ,
rank() over(partition by c.city order by sum(p.cost_price) desc )  as "rnk"
from customers c 
join orders on c.customer_id=orders.customer_id
join products p on orders.product_id=p.product_id
group by c.customer_name,c.city)
select customer_name,city,cost_price from cus 
where rnk = 1;




-- Q11
-- Find products that have never been ordered.
SELECT *
FROM products 
WHERE products.product_id NOT IN (
    SELECT orders.product_id
    FROM orders 
);


-- Q12
-- Find the month with the highest total revenue.
select monthname(orders.order_date) as mnt,sum(products.cost_price) as total
from orders
 join products  on orders.product_id=products.product_id
group by mnt
order by total desc
limit 1;


-- Q13
-- Find customers whose spending is greater than the average spending of all customers.
select customers.customer_name,avg(products.price) from customers
join orders on customers.customer_id=orders.customer_id
join products on orders.product_id=products.product_id
group by customers.customer_name
having avg(products.price)<= all (select products.price from products);

with cte as (select customers.customer_name as cus_name,sum(products.price) as p_price from customers
join orders on customers.customer_id=orders.customer_id
join products on orders.product_id=products.product_id
group by customers.customer_name)
select cus_name,p_price from cte
where p_price> (select avg(p_price) from cte);

-- Q14
-- Find the top 3 products in each category based on revenue.
with cte as (select product_name,category,sum(cost_price) as total, rank() over( partition by category order by sum(cost_price)) as rnk
 from products
 group by product_name,category)
 select product_name,category,total,rnk from cte 
 where rnk 
 <4
order by category;


-- Q15
-- Calculate total profit for each product.
-- Profit = (price - cost_price) × quantity

select p.product_name,sum((p.price-p.cost_price)*orders.quantity) as profit from  orders
join products p on orders.product_id=p.product_id
group by p.product_name
order by profit desc ;


-- Q16
-- Find the product with the highest total profit.
select p.product_name,sum((p.price-p.cost_price)*orders.quantity) as profit from  orders
join products p on orders.product_id=p.product_id
group by p.product_name
order by profit desc
limit 1  ;


-- Q17
-- Find customers who placed more orders than the average number of orders per customer.
with cte as (select customers.customer_name as cus_name,count(orders.order_id) as total_ord from customers
join orders on customers.customer_id=orders.customer_id
join products on orders.product_id=products.product_id
group by customers.customer_name)
select cus_name,total_ord from cte
where total_ord> (select avg(total_ord) from cte);


-- Q18
-- Calculate monthly revenue and running monthly revenue.
select monthname(orders.order_date) as mnt,sum(products.cost_price) as reven,
sum(sum(products.cost_price)) over (order by monthname(orders.order_date) ) as running
from orders
join products  on orders.product_id=products.product_id
group by mnt
order by mnt;
 



-- Q19
-- Find customers who purchased Electronics but never purchased Fashion.

select customers.customer_name as nme, products.category  from customers
join orders on customers.customer_id=orders.customer_id
join products  on orders.product_id=products.product_id
where products.category ="Electronics"  ;

-- nahi aata 


-- Q20
-- Find the highest-revenue product in each city.



-- Q21
-- Calculate each customer's percentage contribution to total revenue.
select customers.customer_name,sum(products.price*orders.quantity) as total_revenue,
round((SUM(products.price * orders.quantity) * 100.0) / 
        SUM(SUM(products.price * orders.quantity)) OVER (),2) as contribution_per  from customers
join orders on customers.customer_id=orders.customer_id
join products  on orders.product_id=products.product_id
group by customers.customer_name;


-- Q22
-- Find customers whose spending is greater than the average spending of customers from their own city.



-- Q23
-- Find the second-highest revenue product in each category.
with cte as (select product_name,category,sum(cost_price) as total, rank() over( partition by category order by sum(cost_price)) as rnk
 from products
 group by product_name,category)
 select product_name,category,total,rnk from cte 
 where rnk 
 =2
order by category;


-- Q24
-- Find the average order value for each customer and classify:
-- •	High → ≥ ₹30,000 
-- •	Medium → ₹10,000–₹29,999 
-- •	Low → < ₹10,000 
select orders.order_id, avg(orders.quantity*products.price)  as "avg_price",
(case 
when avg(orders.quantity*products.price) >= 30000 then "High"
when avg(orders.quantity*products.price) between 10000 and 29999 then "Medium"
when avg(orders.quantity*products.price) < 10000 then "low"
end )as price_seg
from orders 
join products  on orders.product_id=products.product_id
group by orders.order_id;


-- Q25
-- Find customers who have placed at least 3 orders and spent more than ₹50,000.




-- Q26
-- Find the category having the highest average profit per product.




-- Q27
-- Find customers who purchased the most expensive product.
select distinct(customers.customer_name),products.product_name,products.price  from customers
join orders on customers.customer_id=orders.customer_id
join products  on orders.product_id=products.product_id
where products.price=(select max(products.price)  from products);


-- Q28
-- Find the month-over-month revenue change using LAG().
select month(orders.order_date) as mnt,sum(orders.quantity*products.price) as total
 ,lag(sum(orders.quantity*products.price)) over( order by month(orders.order_date)) from 
orders
join products  on orders.product_id=products.product_id
group by mnt;


-- Q29
-- Find the top 3 customers from each city based on total spending.
with  cte as 
(select customers.customer_name as namess,customers.city as cty ,sum(products.price) as total,
rank() over ( partition by customers.city order by sum(products.price)) as rnk
 from customers
join orders on customers.customer_id=orders.customer_id
join products  on orders.product_id=products.product_id
group by customers.customer_name,customers.city
)
select namess,cty,total,rnk from cte
where rnk<4;

WITH RankedCustomers AS (
    SELECT 
        c.customer_name,
        c.city,
        ROUND(SUM(o.quantity * p.price * (1 - o.discount / 100)), 2) AS total_spending,
        DENSE_RANK() OVER (
            PARTITION BY c.city 
            ORDER BY SUM(o.quantity * p.price * (1 - o.discount / 100)) DESC
        ) AS rnk
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN products p ON o.product_id = p.product_id
    GROUP BY c.customer_id, c.customer_name, c.city
)
SELECT 
    customer_name,
    city,
    total_spending,
    rnk
FROM RankedCustomers
WHERE rnk <= 3;


-- Q30
-- Find products whose total revenue is greater than the average revenue of all products.
SELECT 
    products.product_name,
    SUM(orders.quantity * products.price * (1 - orders.discount / 100)) AS total_revenue
FROM
    orders
        JOIN
    products ON orders.product_id = products.product_id
GROUP BY products.product_name
HAVING SUM(orders.quantity * products.price * (1 - orders.discount / 100)) > (SELECT 
        AVG(product_total_revenue)
    FROM
        (SELECT 
            SUM(o2.quantity * p2.price * (1 - o2.discount / 100)) AS product_total_revenue
        FROM
            orders o2
        JOIN products p2 ON o2.product_id = p2.product_id
        GROUP BY p2.product_id) AS ProductRevenues)
ORDER BY total_revenue DESC;

WITH ProductRevenues AS (
    SELECT 
        products.product_id,
        products.product_name,
        SUM(orders.quantity * products.price * (1 - orders.discount / 100)) AS total_revenue
    FROM orders
    JOIN products ON orders.product_id = products.product_id
    GROUP BY products.product_id, products.product_name
),
AverageRevenue AS (
    SELECT AVG(total_revenue) AS global_average FROM ProductRevenues
)
SELECT 
    product_name,
    ROUND(total_revenue, 2) AS total_revenue
FROM ProductRevenues
WHERE total_revenue > (SELECT global_average FROM AverageRevenue)
ORDER BY total_revenue DESC;



-- Q31
-- Find customers who have purchased from every product category.




-- Q32
-- Calculate customer order count and classify customers:
-- •	New → 1 order 
-- •	Regular → 2–3 orders 
-- •	Loyal → 4–5 orders 
-- •	Highly Loyal → >5 orders 

SELECT 
    customers.customer_id,customers.customer_name,COUNT(orders.order_id) AS total_orders,
    CASE 
WHEN COUNT(orders.order_id) = 1 THEN 'New'
WHEN COUNT(orders.order_id) BETWEEN 2 AND 3 THEN 'Regular'
 WHEN COUNT(orders.order_id) BETWEEN 4 AND 5 THEN 'Loyal'
ELSE 'Highly Loyal'
    END AS customer_classification
FROM customers
 JOIN orders ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id, customers.customer_name
ORDER BY total_orders DESC;



-- Q33
-- Find the most profitable category.
SELECT products.category,SUM((products.price - products.cost_price) * orders.quantity) AS simple_profit
FROM products
INNER JOIN orders ON products.product_id = orders.product_id
GROUP BY products.category
ORDER BY simple_profit DESC
LIMIT 1;



-- Q34
-- Find customers whose latest order value is greater than their average order value.





-- Q35
-- Find the top 10% customers based on total spending.




-- Q36
-- Find the highest-selling product by quantity in each category.






-- Q37
-- Calculate the percentage of cancelled orders for each payment method.






-- Q38
-- Find customers whose total spending increased compared with their previous month.