<p align="center">
  <img src="docs/ecommerce_project.png" alt="E-Commerce SQL Project" width="100%">
</p>

# E-Commerce-SQL-Project
E-commerce Database Management and SQL Analysis Project

## Project Overview

The **E-Commerce Sales & Business Analytics** project is designed to analyze an e-commerce business database using MySQL. The project focuses on understanding customer purchasing behavior, product performance, seller revenue, order trends, payment activities, and product returns.
The database contains nine interconnected tables with realistic sample data. SQL queries are used to extract meaningful insights and solve business-related questions.

## Project Objectives

- Analyze customer purchasing behavior.
- Identify top-selling products and high-performing sellers.
- Calculate total sales and seller-wise revenue.
- Analyze monthly and yearly sales trends.
- Identify customers with frequent purchases.
- Examine order statuses and payment methods.
- Analyze product returns and refund amounts.
- Practice SQL concepts using real-world business scenarios.

## Tools & Technologies

- **Database:** MySQL 8.0
- **Language:** SQL
- **Platform:** MySQL Command Line Client

## Database Design

The project consists of nine interconnected tables:

1. Customers
2. Addresses
3. Sellers
4. Products
5. Orders
6. Order_Items
7. Payments
8. Returns
9. Reviews

### 1. Customers Table

Stores customer information, including personal details and registration information.

| Column | Data Type | Description |
|---|---|---|
| customer_id | INT AUTO_INCREMENT | Primary Key – Unique customer identifier |
| customer_name | VARCHAR(100) | Customer's full name (NOT NULL) |
| email | VARCHAR(100) | Unique customer email address (NOT NULL) |
| gender | VARCHAR(10) | Customer's gender (Optional) |
| date_of_birth | DATE | Customer's date of birth (Optional) |
| city | VARCHAR(50) | Customer's city (Optional) |
| state | VARCHAR(50) | Customer's state (Optional) |
| registration_date | DATE | Customer registration date (Optional) |

### 2. Addresses Table

Stores delivery addresses associated with customers.

| Column | Data Type | Description |
|---|---|---|
| address_id | INT AUTO_INCREMENT | Primary Key – Unique address identifier |
| customer_id | INT | Indexed column – Associated customer ID (Optional) |
| address_type | VARCHAR(20) | Type of address (Optional) |
| street_address | VARCHAR(150) | Customer's street address (Optional) |
| city | VARCHAR(50) | Delivery city (Optional) |
| state | VARCHAR(50) | Delivery state (Optional) |
| postal_code | VARCHAR(10) | Postal code (Optional) |
| country | VARCHAR(50) | Delivery country (Default: India) |

### 3. Sellers Table

Stores information about sellers registered on the e-commerce platform.

| Column | Data Type | Description |
|---|---|---|
| seller_id | INT AUTO_INCREMENT | Primary Key – Unique seller identifier |
| seller_name | VARCHAR(100) | Seller's name (NOT NULL) |
| email | VARCHAR(100) | Unique seller email address (NOT NULL) |
| phone | VARCHAR(15) | Unique seller contact number (Optional) |
| business_address | VARCHAR(200) | Seller's business address (Optional) |
| created_at | DATETIME | Seller registration date and time (Default: CURRENT_TIMESTAMP) |

### 4. Products Table

Stores product details, including seller information, product prices, and available stock.

| Column | Data Type | Description |
|---|---|---|
| product_id | INT AUTO_INCREMENT | Primary Key – Unique product identifier |
| seller_id | INT | Indexed column – Associated seller ID (NOT NULL) |
| product_name | VARCHAR(150) | Name of the product (NOT NULL) |
| description | TEXT | Description of the product (Optional) |
| price | DECIMAL(10,2) | Price of the product (NOT NULL) |
| stock_quantity | INT | Available stock quantity (Default: 0) |

### 5. Orders Table

Stores customer order information, including order dates, statuses, and total amounts.

| Column | Data Type | Description |
|---|---|---|
| order_id | INT AUTO_INCREMENT | Primary Key – Unique order identifier |
| customer_id | INT | Indexed column – Associated customer ID (NOT NULL) |
| address_id | INT | Indexed column – Associated delivery address ID (NOT NULL) |
| order_date | DATETIME | Date and time when the order was placed (Default: CURRENT_TIMESTAMP) |
| status | VARCHAR(30) | Current order status (NOT NULL) |
| total_amount | DECIMAL(10,2) | Total amount of the order (Default: 0.00) |

### 6. Order_Items Table

Stores individual products included in each order, along with their quantities and subtotals.

| Column | Data Type | Description |
|---|---|---|
| order_item_id | INT AUTO_INCREMENT | Primary Key – Unique order item identifier |
| order_id | INT | Indexed column – Associated order ID (NOT NULL) |
| product_id | INT | Indexed column – Associated product ID (NOT NULL) |
| quantity | INT | Quantity of the product ordered (NOT NULL) |
| unit_price | DECIMAL(10,2) | Price of one unit at the time of purchase (NOT NULL) |
| subtotal | DECIMAL(12,2) | Total price for the ordered quantity (NOT NULL) |

### 7. Payments Table

Stores payment-related information for customer orders.

| Column | Data Type | Description |
|---|---|---|
| payment_id | INT AUTO_INCREMENT | Primary Key – Unique payment identifier |
| order_id | INT | Indexed column – Associated order ID (NOT NULL) |
| payment_date | DATETIME | Date and time of payment (Optional) |
| payment_method | VARCHAR(30) | Method used for payment (NOT NULL) |
| amount | DECIMAL(12,2) | Amount paid (NOT NULL) |
| payment_status | VARCHAR(20) | Current payment status (NOT NULL) |
| transaction_id | VARCHAR(50) | Unique payment transaction identifier (Optional) |

### 8. Returns Table

Stores information about returned products, including return reasons and refund amounts.

| Column | Data Type | Description |
|---|---|---|
| return_id | INT AUTO_INCREMENT | Primary Key – Unique return identifier |
| order_id | INT | Indexed column – Associated order ID (NOT NULL) |
| product_id | INT | Indexed column – Associated product ID (NOT NULL) |
| return_date | DATE | Date when the product was returned (NOT NULL) |
| return_reason | VARCHAR(100) | Reason for returning the product (Optional) |
| quantity | INT | Quantity of products returned (NOT NULL) |
| refund_amount | DECIMAL(12,2) | Amount refunded to the customer (NOT NULL) |
| return_status | VARCHAR(30) | Current return status (NOT NULL) |

### 9. Reviews Table

Stores customer reviews and ratings for purchased products.

| Column | Data Type | Description |
|---|---|---|
| review_id | INT AUTO_INCREMENT | Primary Key – Unique review identifier |
| customer_id | INT | Indexed column – Associated customer ID (NOT NULL) |
| product_id | INT | Indexed column – Associated product ID (NOT NULL) |
| order_id | INT | Indexed column – Associated order ID (NOT NULL) |
| rating | INT | Rating given by the customer (NOT NULL) |
| review_title | VARCHAR(150) | Title of the review (Optional) |
| review_comment | TEXT | Detailed customer feedback (Optional) |
| review_date | DATE | Date when the review was submitted (NOT NULL) |

## Entity Relationship Diagram (ER Diagram)

The ER diagram illustrates the relationships between the nine tables and their primary and foreign keys.

![E-Commerce Database ER Diagram](docs/ecommerce_er_diagram.png)

## Project Results

[**E-Commerce Database SQL Script**](data/ecommerce_database.sql)

## SQL Query Tasks

### Q1. Display the names and email addresses of all customers who belong to Pune.
Query:
```sql 
select customer_name,email,city from customers where city='pune';
```

![Query 1 Output](./docs/query1.png)

### Q2. Find all products whose price is greater than ₹1,000.
Query:
```sql 
select * from products where price > 1000 ;
```

![Query 2 Output](./docs/query2.png)

### Q3. Display all products sorted by price in descending order.
Query:
```sql 
select * from products order by price desc ;
```

![Query 3 Output](./docs/query3.png)

### Q4. Find all orders whose order status is 'Delivered'.
Query:
```sql 
select * from orders where status = 'delivered' ;
```

![Query 4 Output](./docs/query4.png)

### Q5. Display all unique cities from the customers table.
Query:
``` sql 
select distinct city from customers;
```

![Query 5 Output](./docs/query5.png)

### Q6. Find the 5 most expensive products from the products table.
Query:
``` sql
select * from products order by price desc limit 5;
```

![Query 6 Output](./docs/query6.png)

### Q7. Find all customers whose names start with the letter 'A'.
Query:
```sql
select * from customers where customer_name like 'A%' ;
```

![Query 7 Output](./docs/query7.png)

### Q8. Find products whose stock quantity is between 10 and 50.
Query:
```sql 
select * from products where stock_quantity between 10 and 50 ;
```

![Query 8 Output](./docs/query8.png)

### Q9. Display all orders of jan-2026.
Query:
```sql 
select * from orders where order_date between '2026-01-01' and '2026-02-01';
```

![Query 9 Output](./docs/query9.png)

### Q10. Count the total number of customers registered in the customers table.
Query:
```sql 
select count(*) as total_customers from customers;
```

![Query 10 Output](./docs/query10.png)

### Q11. Find the average price of all products.
Query:
```sql
select avg(price) as average_product_price from products;
```

![Query 11 Output](./docs/query11.png)

### Q12. Find the minimum and maximum product prices.
Query:
```sql
select min(price) as mimimum_product_price,max(price) as maximum_product_price from products;
```

![Query 12 Output](./docs/query12.png)

### Q13. Find total number of returned products.
Query:
```sql 
select count(*) as total_returned_products from returns;
```

![Query 13 Output](./docs/query13.png)

### Q14. Find how many products got 5 star rating.
Query:
```sql
select count(*) as total_5_star_products from reviews where rating = 5 ;
```

![Query 14 Output](./docs/query14.png)

### Q15. Find customers with multiple addresses.
Query:
```sql
select customer_id from addresses group by customer_id having count(customer_id)>1;
```

![Query 15 Output](./docs/query15.png)

### Q16. Find the total number of orders placed by each customer. Display customer ID, customer name and total orders.
Query:
```sql
 select customers.customer_id,customer_name,count(orders.customer_id) as total_orders
 from customers left join orders on
 customers.customer_id = orders.customer_id
 group by customers.customer_id;
```

![Query 16 Output](./docs/query16.png)

### Q17. Find the top 10 customers who have spent the most money on orders. Display customer name and total spending.
Query:
```sql
select customer_name,sum(total_amount) as total_spending
from customers inner join orders on
customers.customer_id = orders.customer_id
group by customer_name
order by sum(total_amount) desc limit 10;
```

![Query 17 Output](./docs/query17.png)

### Q18. Display each seller's name, total number of products and total stock quantity. 
Query:
```sql
select seller_name,count(products.seller_id)as total_products,sum(stock_quantity) as total_stock
from sellers left join products on
sellers.seller_id = products.seller_id
group by seller_name;
```

![Query 18 Output](./docs/query18.png)

### Q19. Find products that have never been ordered. Display product ID, product name and seller name.
Query:
```sql 
select products.product_id,product_name,seller_name
from products inner join sellers on products.seller_id = sellers.seller_id
left join order_items on order_items.product_id = products.product_id
where order_items.product_id is null;
```

![Query 19 Output](./docs/query19.png)

### Q20. Find the top 10 best-selling products based on total quantity sold. Display product id,product name, seller name and total quantity sold.
Query:
```sql
select products.product_id,product_name,seller_name,sum(order_items.quantity) as total_quantity_sold
from products inner join sellers on products.seller_id = sellers.seller_id
inner join order_items on order_items.product_id = products.product_id
group by products.product_id,product_name,seller_name
order by sum(order_items.quantity) desc limit 10;
```

![Query 20 Output](./docs/query20.png)

### Q21. Calculate total revenue generated by each seller. Display seller name and total revenue.
Query:
```sql
select seller_name,sum(subtotal) as total_revenue
from sellers left join products on
sellers.seller_id = products.seller_id
left join order_items on
products.product_id = order_items.product_id
group by seller_name;
```

![Query 21 Output](./docs/query21.png)

### Q22. Find customers who have placed more than 3 orders and have spent more than ₹10,000.
Query:
```sql
select customer_name,count(orders.customer_id) as total_orders,sum(total_amount) as total_spendings
from customers inner join orders on customers.customer_id = orders.customer_id
group by customer_name having count(orders.customer_id)>3 and sum(total_amount)>10000;
```

![Query 22 Output](./docs/query22.png)

### Q23. Find sellers whose products have generated more than ₹50,000 in sales.
Query:
```sql
select seller_name,sum(subtotal) as total_revenue
from sellers inner join products on sellers.seller_id = products.seller_id
inner join order_items on products.product_id = order_items.product_id
group by seller_name having sum(subtotal) > 50000 ;
```

![Query 23 Output](./docs/query23.png)

### Q24. Find products whose price is higher than the average price of all products.
Query:
```sql
select * from products where price >(select avg(price) from products);
```

![Query 24 Output](./docs/query24.png)

### Q25. Find customers who have never placed an order.
Query:
```sql
select * from customers where customer_id not in (select customer_id from orders);
```
![Query 25 Output](./docs/query25.png)

### Q26. Find customers who have placed at least one order with an amount greater than the average order amount.
Query:
```sql
select customer_name from customers
inner join orders on customers.customer_id = orders.customer_id
where total_amount >
(select avg(total_amount) from orders);
```

![Query 26 Output](./docs/query26.png)

### Q27. Find the second-highest-priced product without using LIMIT.
Query:
```sql
select product_name,price from products
where price = ( select max(price) from products where price <
(select max(price) from products));
```

![Query 27 Output](./docs/query27.png)

### Q28. Find products whose price is higher than the average price of products belonging to the same seller.
Query:
```sql
select product_name,seller_id,price
from products as p1
where price >
(select avg(price) from products as p2 where p1.seller_id = p2. seller_id);
```

![Query 28 Output](./docs/query28.png)

### Q29. Find customers who have successfully completed all their payments for their orders.
Query:
```sql
select customer_name
from customers inner join orders on
customers.customer_id = orders.customer_id
inner join payments on
payments.order_id = orders.order_id
group by customers.customer_id,customer_name
having count(distinct orders.order_id)=
count(distinct case when payment_status = 'successful' then orders.order_id end);
```

![Query 29 Output](./docs/query29.png)

### Q30. Find sellers who have no products listed in the products table.
Query:
```sql
select sellers.seller_id,seller_name
from sellers left join products on
sellers.seller_id = products.seller_id
where products.product_id is null;
```

![Query 30 Output](./docs/query30.png)

### Q31. Calculate the total revenue generated each month. Display year, month and monthly revenue.
Query:
```sql
with revenue as (
select year(order_date) as year,month(order_date) as month, total_amount from orders)
select month,year,sum(total_amount) as monthly_revenue from revenue
group by year,month
order by year,month;
```

![Query 31 Output](./docs/query31.png)

### Q32. Find customers whose total spending is greater than the average spending per customer.
Query:
```sql
with spendings as(
select customers.customer_id,customer_name,sum(total_amount) as total_spendings
from customers inner join orders
on customers.customer_id = orders.customer_id
group by customers.customer_id,customer_name),
average_spendings as(
select avg(total_spendings) as avg_spending from spendings)
select customer_id,customer_name,total_spendings
from spendings
where total_spendings >
(select avg_spending from average_spendings);
```

![Query 32 Output](./docs/query32.png)

### Q33. Find the percentage contribution of each seller to the overall sales revenue.
Query:
```sql
with seller_revenue as(
select sellers.seller_id,seller_name,sum(subtotal) as seller_total_revenue
from sellers left join products
on sellers.seller_id = products.seller_id
left join order_items
on products.product_id = order_items.product_id
group by
sellers.seller_id , seller_name),
total_revenue as (
select sum(subtotal) as total_rev from order_items)
select seller_id,seller_name,seller_total_revenue,round((seller_total_revenue/total_rev)*100,2) as sellers_contribution_in_percentage
from seller_revenue cross join total_revenue;
```

![Query 33 Output](./docs/query33.png)

### Q34. Identify customers who placed their first order in each year.
Query:
```sql
with first_order as(
select customer_id,min(order_date) as first_order_date
from orders
group by customer_id )
select year(first_order_date) as order_year,
first_order.customer_id,customer_name,first_order_date
from first_order
inner join customers on
first_order.customer_id = customers.customer_id
order by order_year,first_order_date;
```

![Query 34 Output](./docs/query34.png)

### Q35. Find the top 3 customers by total spending in each city.
Query:
```sql
with customer_spending as(
select customers.customer_id,customer_name,city,sum(total_amount) as total_spendings
from customers inner join orders on
customers.customer_id = orders.customer_id
group by customers.customer_id,customer_name,city),
ranked_customers as(
select customer_id,customer_name,city,total_spendings,
dense_rank() over(partition by city order by total_spendings desc)
as spending_rank from customer_spending)
select customer_id,customer_name,city,total_spendings,spending_rank
from ranked_customers
where spending_rank <= 3
order by city,spending_rank;
```

![Query 35 Output](./docs/query35.png)

### Q36. Rank all products based on their prices from highest to lowest using RANK().
Query:
```sql
select product_name,price,rank() over(order by price desc) from products;
```

![Query 36 Output](./docs/query36.png)

### Q37. Find the top 3 most expensive products for each seller using DENSE_RANK()
Query:
```sql
with ranked_products as(
select sellers.seller_id,seller_name,product_name,price,
dense_rank() over(partition by products.seller_id order by price desc) as product_ranking
from products inner join sellers on
products.seller_id = sellers.seller_id)
select * from ranked_products
where product_ranking <= 3
order by seller_id,product_ranking;
```

![Query 37 Output](./docs/query37.png)

### Q38. Assign a row number to every order placed by each customer, ordered by order date.
Query:
```sql
select customer_id,order_id,order_date,
row_number() over(partition by customer_id order by order_date) as order_number
from orders
order by customer_id,order_date;
```

![Query 38 Output](./docs/query38.png)

### Q39. Calculate the running total of revenue based on order dates.
Query:
```sql
select order_id,order_date,
sum(total_amount) over(order by order_date) as running_total
from orders;
```

![Query 39 Output](./docs/query39.png)

### Q40. Find the difference between each customer's current order amount and their previous order amount.
Query:
```sql
select customer_id,order_id,order_date,total_amount as current_order_amount,
lag(total_amount) over(partition by customer_id order by order_date,order_id)
as previous_order_amount,
total_amount - lag(total_amount) over(partition by customer_id order by order_date,order_id)
as amount_difference
from orders
order by customer_id,order_date,order_id;
```

![Query 40 Output](./docs/query40.png)

### Q41. Find the first order and latest order of every customer.
Query:
```sql
select distinct orders.customer_id,customer_name,
min(order_date) over(partition by orders.customer_id)
as first_order_date,
max(order_date) over(partition by orders.customer_id)
as latest_order_date
from customers inner join orders on
customers.customer_id = orders.customer_id
order by orders.customer_id;
```
![Query 41 Output](./docs/query41.png)

### Q42. Calculate each product's percentage contribution to its seller's total revenue.
Query:
```sql
with product_revenue as (
select sellers.seller_id,seller_name,products.product_id,product_name,sum(subtotal) AS product_total_revenue
from sellers left join products
on sellers.seller_id = products.seller_id
left join order_items on products.product_id = order_items.product_id
group by sellers.seller_id,seller_name,products.product_id, product_name)
select seller_id,seller_name,product_id,product_name,product_total_revenue as product_total_revenue,
sum(product_total_revenue) over (partition by seller_id) as seller_total_revenue,
round((product_total_revenue * 100.0) /sum(product_total_revenue) over (partition by seller_id),2) as product_contribution_percentage
from product_revenue order by seller_id, product_contribution_percentage desc;
```

![Query 42 Output](./docs/query42.png)

### Q43. Find the highest-revenue-generating product for each seller.
Query:
```sql
with product_revenue as (
select sellers.seller_id,seller_name,products.product_id,product_name,sum(subtotal) as product_total_revenue
from sellers left join products on sellers.seller_id = products.seller_id
left join order_items on products.product_id = order_items.product_id
group by sellers.seller_id,seller_name,products.product_id,product_name),
ranked_products as (
select *,dense_rank() over (partition by seller_id order by product_total_revenue desc) as revenue_rank from product_revenue)
select seller_id,seller_name,product_id,product_name,product_total_revenue from ranked_products where revenue_rank = 1 order by seller_id;
```

![Query 43 Output](./docs/query43.png)

### Q44. Classify customers into three groups based on their total spending:
- High Value: Spending above ₹20,000
- Medium Value: Spending between ₹5,000 and ₹20,000
- Low Value: Spending below ₹5,000
Display customer name, total spending and customer segment.
Query:
```sql
with customer_spending as (
select customers.customer_id,customer_name,sum(total_amount) as total_spending
from customers inner join orders
on customers.customer_id = orders.customer_id
group by customers.customer_id,customer_name)
select customer_name,total_spending,
case
when total_spending > 20000 then 'high value'
when total_spending between 5000 and 20000 then 'medium value'
when total_spending < 5000 then 'low value'
end as customer_segment
from customer_spending order by total_spending desc;
```

![Query 44 Output](./docs/query44.png)

### Q45. Calculate monthly revenue and compare it with the previous month's revenue. Display the percentage growth or decline.
Query:
```sql
with monthly_revenue as (
select year(order_date) as revenue_year,month(order_date) as revenue_month,sum(total_amount) as current_month_revenue
from orders
group by year(order_date),month(order_date)),
revenue_comparison as (
select revenue_year,revenue_month,current_month_revenue,lag(current_month_revenue) over (order by revenue_year,revenue_month)
as previous_month_revenue from monthly_revenue)
select revenue_year,revenue_month,current_month_revenue,previous_month_revenue,
round((current_month_revenue - previous_month_revenue) * 100.0 / nullif(previous_month_revenue, 0),2) as growth_percentage
from revenue_comparison order by revenue_year, revenue_month;
```

![Query 45 Output](./docs/query45.png)

### Q46. Find the success rate of payments for each payment method.  
Query:
```sql
select payment_method,count(*) as total_payments,
sum(case when payment_status = 'successful' then 1 else 0 end) as successful_payments,
round(sum(case when payment_status = 'successful' then 1 else 0 end)*100.0/count(*),2) as success_rate_percentage
from payments group by payment_method order by success_rate_percentage desc;
```
![Query 46 Output](./docs/query46.png)

### Q47. Identify products that have generated high revenue but currently have low stock (less than 10 units).
Query:
```sql
with product_revenue as (
select products.product_id,product_name,stock_quantity,sum(subtotal) as total_revenue
from products left join order_items on products.product_id = order_items.product_id
group by products.product_id,product_name,stock_quantity)
select product_id,product_name,stock_quantity,total_revenue
from product_revenue where stock_quantity < 10 and total_revenue > 10000 order by total_revenue desc;
```

![Query 47 Output](./docs/query47.png)

### Q48. Find customers who placed orders in at least two different months.
Query:
```sql
select customers.customer_id,customer_name,count(distinct month(order_date)) as total_months
from customers inner join orders on customers.customer_id = orders.customer_id
group by customers.customer_id,customer_name
having count(distinct month(order_date)) >= 2;
```

![Query 48 Output](./docs/query48.png)

### Q49. Rank sellers based on their total revenue and display their rank, seller name and total revenue.
Query:
```sql
with seller_revenue as (
select sellers.seller_id,seller_name,sum(subtotal) as total_revenue
from sellers inner join products on sellers.seller_id = products.seller_id
inner join order_items on products.product_id = order_items.product_id
group by sellers.seller_id, seller_name)
select dense_rank() over (order by total_revenue desc) as seller_rank,seller_name,total_revenue
from seller_revenue order by seller_rank;
```

![Query 49 Output](./docs/query49.png)

### Q50. Find orders where the sum of individual order-item subtotals does not match the total_amount stored in the orders table.
Query:
```sql
select orders.order_id,orders.total_amount,sum(order_items.subtotal) as calculated_total
from orders inner join order_items on orders.order_id = order_items.order_id
group by orders.order_id,orders.total_amount
having orders.total_amount != sum(order_items.subtotal);
```

![Query 50 Output](./docs/query50.png)

## SQL Concepts Used

The project covers various SQL concepts, including:

- **Basic SQL:** SELECT, WHERE, ORDER BY, DISTINCT, LIMIT.
- **Aggregate Functions:** COUNT(), SUM(), AVG(), MIN(), MAX().
- **Grouping:** GROUP BY and HAVING.
- **Joins:** INNER JOIN, LEFT JOIN, and SELF JOIN.
- **Conditional Logic:** CASE statements.
- **Subqueries:** Nested queries and correlated subqueries.
- **CTEs:** Common Table Expressions.
- **Window Functions:** ROW_NUMBER(), RANK(), DENSE_RANK(), LAG(), and LEAD().
- **Date Functions:** YEAR(), MONTH(), EXTRACT(), and DATE_FORMAT().

## Project Folder Structure

```text
E-Commerce-SQL-Project/
│
├── data/
│   └── ecommerce_database.sql
│
├── queries/
│   └── analysis_queries.sql
│
├── images/
│   ├── er_diagram.png
│   └── query_outputs.png
│
└── README.md
```

## Advantages of the Project

- Provides practical experience with MySQL.
- Demonstrates database design and relational concepts.
- Covers beginner, intermediate, and advanced SQL queries.
- Applies SQL concepts to realistic e-commerce business scenarios.
- Develops data analysis and problem-solving skills.

## Limitations

- The project uses sample data rather than a live e-commerce database.
- The analysis is limited to the information available in the database.
- It does not include a live application or real-time data updates.
- Business insights depend on the accuracy and completeness of the sample data.

## Future Scope

- Build an interactive Power BI dashboard using the database.
- Perform advanced sales and customer segmentation analysis.
- Add more business metrics and analytical queries.
- Connect the database to Python for further data analysis.
- Develop a simple application to interact with the database.

## Conclusion

This project provided practical experience in designing and analyzing a relational database using MySQL. By working with nine interconnected tables and solving 50 business-related SQL problems, it helped strengthen my understanding of SQL concepts, database relationships, and data analysis techniques.

The project demonstrates how SQL can be used to transform structured e-commerce data into meaningful business insights.


