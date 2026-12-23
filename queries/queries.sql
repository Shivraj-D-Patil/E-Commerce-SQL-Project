-- PROJECT: E-Commerce datbase management system
-- DATABASE: E-commerce
-- TOOL: MySQL 8.0
-- PROJECT BY: Shivraj Patil
-- =====================================================

USE ecommerce_project;

-- Q1. Display the names and email addresses of all customers who belong to Pune.
Query:
mysql> select customer_name,email,city from customers where city='pune';
+-----------------+------------------+------+
| customer_name   | email            | city |
+-----------------+------------------+------+
| Akash More      | akash@gmail.com  | Pune |
| Gaurav Kulkarni | gaurav@gmail.com | Pune |
| Sanket Patil    | sanket@gmail.com | Pune |
| Rahul Verma     | rahul@gmail.com  | Pune |
| Sahil Kapoor    | sahil@gmail.com  | Pune |
+-----------------+------------------+------+
5 rows in set (0.09 sec)

-- Q2. Find all products whose price is greater than ₹1,000.
Query:
mysql> select * from products where price > 1000 ;
+------------+-----------+----------------------+---------------------------------------------------------+----------+----------------+
| product_id | seller_id | product_name         | description                                             | price    | stock_quantity |
+------------+-----------+----------------------+---------------------------------------------------------+----------+----------------+
|          1 |         1 | Dell Inspiron Laptop | 15-inch laptop with Intel Core i5 processor and 8GB RAM | 52999.00 |             25 |
|          3 |         1 | Mechanical Keyboard  | RGB mechanical gaming keyboard                          |  2499.00 |             65 |
|          4 |         1 | Samsung Monitor      | 24-inch Full HD LED monitor                             |  8999.00 |             30 |
|          7 |         2 | Men Jeans            | Slim-fit denim jeans for men                            |  1499.00 |             55 |
|          8 |         2 | Women Summer Dress   | Floral printed summer dress                             |  1899.00 |             40 |
|          9 |         3 | Office Chair         | Adjustable ergonomic office chair                       |  5999.00 |             20 |
|         10 |         3 | Study Table          | Wooden study table with storage drawer                  |  4499.00 |             35 |
|         11 |         3 | Bookshelf            | Five-shelf wooden bookshelf                             |  3499.00 |             18 |
|         13 |         4 | Boat Airdopes 141    | Wireless earbuds with long battery life                 |  1299.00 |            150 |
|         14 |         4 | Smart Watch          | Fitness smartwatch with heart-rate tracking             |  2999.00 |             60 |
|         15 |         4 | Bluetooth Speaker    | Portable Bluetooth speaker with stereo sound            |  1799.00 |             90 |
|         16 |         4 | Power Bank           | 20000mAh fast-charging power bank                       |  1799.00 |             70 |
|         17 |         5 | Women Saree          | Traditional silk blend saree                            |  2499.00 |             45 |
|         19 |         5 | Sports Jacket        | Lightweight jacket for outdoor activities               |  2199.00 |             35 |
|         21 |         6 | Cricket Bat          | English willow cricket bat                              |  2499.00 |             30 |
|         24 |         6 | Dumbbell Set         | Pair of adjustable fitness dumbbells                    |  1999.00 |             45 |
|         29 |         8 | Pressure Cooker      | 5-litre stainless steel pressure cooker                 |  1899.00 |             35 |
|         30 |         8 | Mixer Grinder        | 750W mixer grinder with three jars                      |  2799.00 |             25 |
|         32 |         8 | Dinner Set           | 24-piece ceramic dinner set                             |  1499.00 |             45 |
|         33 |         9 | iPhone 15            | Apple smartphone with 128GB storage                     | 59999.00 |             15 |
|         34 |         9 | Samsung Galaxy M35   | 5G smartphone with 128GB storage                        | 18999.00 |             30 |
|         35 |         9 | Samsung Smart TV     | 43-inch 4K Ultra HD Smart LED TV                        | 32999.00 |             12 |
|         36 |        10 | Running Shoes        | Lightweight running shoes for men                       |  2999.00 |             50 |
|         37 |        10 | Backpack             | Water-resistant laptop backpack                         |  1299.00 |             85 |
|         38 |        10 | Travel Bag           | Large-capacity travel duffel bag                        |  1999.00 |             40 |
|         40 |        11 | Sony Headphones      | Wireless over-ear noise-cancelling headphones           |  3499.00 |             25 |
|         41 |        11 | LED Projector        | Full HD portable LED projector                          | 12999.00 |             10 |
|         42 |        11 | Webcam               | 1080p HD webcam for video conferencing                  |  1999.00 |             55 |
|         43 |        12 | Sofa Set             | Three-seater modern fabric sofa                         | 24999.00 |              8 |
|         44 |        12 | Wooden Dining Table  | Six-seater wooden dining table                          | 14999.00 |             12 |
|         45 |        12 | Bedsheet Set         | Double-bed cotton bedsheet set                          |  1299.00 |             70 |
|         46 |        13 | Football Shoes       | Professional football shoes                             |  2499.00 |             35 |
+------------+-----------+----------------------+---------------------------------------------------------+----------+----------------+
32 rows in set (0.01 sec)

-- Q3. Display all products sorted by price in descending order.
Query:
mysql> select * from products order by price desc ;
+------------+-----------+-------------------------+---------------------------------------------------------+----------+----------------+
| product_id | seller_id | product_name            | description                                             | price    | stock_quantity |
+------------+-----------+-------------------------+---------------------------------------------------------+----------+----------------+
|         33 |         9 | iPhone 15               | Apple smartphone with 128GB storage                     | 59999.00 |             15 |
|          1 |         1 | Dell Inspiron Laptop    | 15-inch laptop with Intel Core i5 processor and 8GB RAM | 52999.00 |             25 |
|         35 |         9 | Samsung Smart TV        | 43-inch 4K Ultra HD Smart LED TV                        | 32999.00 |             12 |
|         43 |        12 | Sofa Set                | Three-seater modern fabric sofa                         | 24999.00 |              8 |
|         34 |         9 | Samsung Galaxy M35      | 5G smartphone with 128GB storage                        | 18999.00 |             30 |
|         44 |        12 | Wooden Dining Table     | Six-seater wooden dining table                          | 14999.00 |             12 |
|         41 |        11 | LED Projector           | Full HD portable LED projector                          | 12999.00 |             10 |
|          4 |         1 | Samsung Monitor         | 24-inch Full HD LED monitor                             |  8999.00 |             30 |
|          9 |         3 | Office Chair            | Adjustable ergonomic office chair                       |  5999.00 |             20 |
|         10 |         3 | Study Table             | Wooden study table with storage drawer                  |  4499.00 |             35 |
|         40 |        11 | Sony Headphones         | Wireless over-ear noise-cancelling headphones           |  3499.00 |             25 |
|         11 |         3 | Bookshelf               | Five-shelf wooden bookshelf                             |  3499.00 |             18 |
|         36 |        10 | Running Shoes           | Lightweight running shoes for men                       |  2999.00 |             50 |
|         14 |         4 | Smart Watch             | Fitness smartwatch with heart-rate tracking             |  2999.00 |             60 |
|         30 |         8 | Mixer Grinder           | 750W mixer grinder with three jars                      |  2799.00 |             25 |
|          3 |         1 | Mechanical Keyboard     | RGB mechanical gaming keyboard                          |  2499.00 |             65 |
|         17 |         5 | Women Saree             | Traditional silk blend saree                            |  2499.00 |             45 |
|         21 |         6 | Cricket Bat             | English willow cricket bat                              |  2499.00 |             30 |
|         46 |        13 | Football Shoes          | Professional football shoes                             |  2499.00 |             35 |
|         19 |         5 | Sports Jacket           | Lightweight jacket for outdoor activities               |  2199.00 |             35 |
|         38 |        10 | Travel Bag              | Large-capacity travel duffel bag                        |  1999.00 |             40 |
|         24 |         6 | Dumbbell Set            | Pair of adjustable fitness dumbbells                    |  1999.00 |             45 |
|         42 |        11 | Webcam                  | 1080p HD webcam for video conferencing                  |  1999.00 |             55 |
|          8 |         2 | Women Summer Dress      | Floral printed summer dress                             |  1899.00 |             40 |
|         29 |         8 | Pressure Cooker         | 5-litre stainless steel pressure cooker                 |  1899.00 |             35 |
|         15 |         4 | Bluetooth Speaker       | Portable Bluetooth speaker with stereo sound            |  1799.00 |             90 |
|         16 |         4 | Power Bank              | 20000mAh fast-charging power bank                       |  1799.00 |             70 |
|          7 |         2 | Men Jeans               | Slim-fit denim jeans for men                            |  1499.00 |             55 |
|         32 |         8 | Dinner Set              | 24-piece ceramic dinner set                             |  1499.00 |             45 |
|         13 |         4 | Boat Airdopes 141       | Wireless earbuds with long battery life                 |  1299.00 |            150 |
|         37 |        10 | Backpack                | Water-resistant laptop backpack                         |  1299.00 |             85 |
|         45 |        12 | Bedsheet Set            | Double-bed cotton bedsheet set                          |  1299.00 |             70 |
|         31 |         8 | Electric Kettle         | 1.5-litre stainless steel electric kettle               |   999.00 |             60 |
|          5 |         2 | Men Casual Shirt        | Cotton casual shirt for everyday wear                   |   999.00 |             80 |
|         22 |         6 | Football                | Durable synthetic football                              |   899.00 |             80 |
|         26 |         7 | Data Science Handbook   | Introduction to data science and analytics              |   899.00 |             50 |
|         12 |         3 | Wall Clock              | Modern decorative wall clock                            |   799.00 |             75 |
|          6 |         2 | Women Kurti             | Printed cotton kurti with comfortable fitting           |   799.00 |            100 |
|         39 |        10 | Leather Wallet          | Genuine leather wallet for men                          |   799.00 |             65 |
|          2 |         1 | HP Wireless Mouse       | Ergonomic wireless mouse with USB receiver              |   799.00 |            120 |
|         23 |         6 | Yoga Mat                | Non-slip exercise and yoga mat                          |   699.00 |            100 |
|         28 |         7 | Physics Fundamentals    | Fundamental concepts of physics                         |   699.00 |             40 |
|         25 |         7 | Python Programming Book | Beginner guide to Python programming                    |   599.00 |             70 |
|         47 |        13 | Resistance Bands        | Set of five fitness resistance bands                    |   599.00 |            100 |
|         18 |         5 | Cotton T-Shirt          | Round-neck cotton T-shirt                               |   499.00 |            200 |
|         27 |         7 | SQL Beginner Guide      | Learn SQL queries and database management               |   499.00 |             90 |
|         48 |        14 | Sunscreen SPF 50        | Broad-spectrum daily sunscreen                          |   499.00 |             90 |
|         50 |        15 | Water Bottle            | One-litre insulated stainless steel bottle              |   499.00 |             75 |
|         20 |         5 | Shampoo                 | Herbal shampoo for regular hair care                    |   399.00 |            110 |
|         49 |        14 | Face Wash               | Gentle daily facial cleanser                            |   299.00 |            120 |
+------------+-----------+-------------------------+---------------------------------------------------------+----------+----------------+
50 rows in set (0.11 sec)

-- Q4. Find all orders whose order status is 'Delivered'.
Query:
mysql> select * from orders where status = 'delivered' ;
+----------+-------------+------------+---------------------+-----------+--------------+
| order_id | customer_id | address_id | order_date          | status    | total_amount |
+----------+-------------+------------+---------------------+-----------+--------------+
|        2 |          43 |         47 | 2026-09-18 10:10:00 | Delivered |      1499.00 |
|        6 |           5 |          7 | 2026-04-15 11:00:00 | Delivered |     12797.00 |
|        8 |          20 |         24 | 2026-01-11 16:50:00 | Delivered |      1899.00 |
|       10 |           1 |          1 | 2026-11-22 17:50:00 | Delivered |      1299.00 |
|       15 |          27 |         31 | 2025-12-15 17:20:00 | Delivered |      9597.00 |
|       16 |           2 |          4 | 2026-06-13 17:30:00 | Delivered |      1797.00 |
|       19 |          29 |         33 | 2025-10-08 19:20:00 | Delivered |      1898.00 |
|       20 |           9 |         12 | 2026-11-16 17:20:00 | Delivered |      1499.00 |
|       25 |          22 |         26 | 2026-01-14 19:10:00 | Delivered |      5999.00 |
|       27 |          28 |         32 | 2026-09-24 12:30:00 | Delivered |      4398.00 |
|       28 |           8 |         11 | 2026-09-13 17:10:00 | Delivered |      4398.00 |
|       30 |          13 |         16 | 2026-01-11 17:40:00 | Delivered |       399.00 |
|       31 |          49 |         53 | 2026-01-20 18:50:00 | Delivered |       999.00 |
|       32 |          21 |         25 | 2026-07-22 16:10:00 | Delivered |      2398.00 |
|       33 |          20 |         61 | 2026-01-24 15:00:00 | Delivered |     29998.00 |
|       34 |          30 |         34 | 2025-07-24 19:40:00 | Delivered |      2999.00 |
|       36 |          17 |         21 | 2026-09-11 13:20:00 | Delivered |      6498.00 |
|       37 |          12 |         60 | 2026-08-12 10:30:00 | Delivered |       899.00 |
|       38 |          20 |         61 | 2025-10-16 13:40:00 | Delivered |     10597.00 |
|       40 |           2 |          4 | 2026-01-26 14:00:00 | Delivered |      1598.00 |
|       41 |          41 |         45 | 2025-10-06 14:00:00 | Delivered |      2397.00 |
|       42 |          21 |         25 | 2026-07-19 14:00:00 | Delivered |       999.00 |
|       46 |          31 |         35 | 2026-06-18 14:20:00 | Delivered |      8999.00 |
|       51 |           9 |         12 | 2026-10-05 14:00:00 | Delivered |      2497.00 |
|       53 |           1 |          2 | 2026-02-22 10:40:00 | Delivered |      2298.00 |
|       55 |          13 |         16 | 2026-04-07 18:20:00 | Delivered |      5598.00 |
|       56 |          23 |         27 | 2025-10-12 09:20:00 | Delivered |      1398.00 |
|       57 |           8 |         11 | 2026-10-05 15:20:00 | Delivered |     29998.00 |
|       58 |          34 |         38 | 2026-03-21 12:40:00 | Delivered |       699.00 |
|       60 |          41 |         45 | 2026-04-22 13:40:00 | Delivered |       799.00 |
|       61 |          15 |         19 | 2025-11-11 16:00:00 | Delivered |      2598.00 |
|       63 |          28 |         32 | 2026-06-06 09:40:00 | Delivered |      1998.00 |
|       65 |          40 |         44 | 2025-12-23 16:10:00 | Delivered |      4499.00 |
|       67 |          13 |         16 | 2025-12-28 19:50:00 | Delivered |      1899.00 |
|       68 |          34 |         38 | 2026-03-12 15:10:00 | Delivered |      1499.00 |
|       69 |          15 |         19 | 2025-07-28 10:30:00 | Delivered |       799.00 |
|       72 |          30 |         63 | 2025-12-13 12:30:00 | Delivered |      2199.00 |
|       73 |           3 |         55 | 2025-08-07 17:50:00 | Delivered |      7897.00 |
|       79 |          36 |         40 | 2026-09-08 17:50:00 | Delivered |      4698.00 |
|       81 |          27 |         31 | 2026-10-24 18:30:00 | Delivered |      1299.00 |
|       84 |          24 |         28 | 2026-02-03 18:10:00 | Delivered |      1998.00 |
|       85 |          38 |         42 | 2026-03-18 11:40:00 | Delivered |      2999.00 |
|       86 |           5 |          7 | 2026-11-13 10:30:00 | Delivered |      2499.00 |
|       87 |          37 |         41 | 2026-05-07 15:10:00 | Delivered |     24999.00 |
|       88 |          32 |         36 | 2026-04-17 15:10:00 | Delivered |       899.00 |
|       89 |          36 |         40 | 2025-10-21 12:30:00 | Delivered |      7497.00 |
|       92 |          34 |         38 | 2026-09-19 10:10:00 | Delivered |     11997.00 |
|       94 |          24 |         28 | 2026-09-16 17:20:00 | Delivered |      3498.00 |
|       95 |          45 |         49 | 2025-08-21 09:30:00 | Delivered |      1497.00 |
|       96 |          42 |         46 | 2025-09-10 15:00:00 | Delivered |      3499.00 |
|       97 |          15 |         18 | 2025-10-28 17:20:00 | Delivered |      8498.00 |
+----------+-------------+------------+---------------------+-----------+--------------+
51 rows in set (0.00 sec)

-- Q5. Display all unique cities from the customers table.
Query:
mysql> select distinct city from customers;
+--------------------+
| city               |
+--------------------+
| Pune               |
| Mumbai             |
| Delhi              |
| Chandigarh         |
| Nashik             |
| Amritsar           |
| Ahmedabad          |
| Patna              |
| Noida              |
| Bhopal             |
| Hyderabad          |
| Kochi              |
| Indore             |
| Kolkata            |
| Jaipur             |
| Kolhapur           |
| Mangalore          |
| Surat              |
| Satara             |
| Thiruvananthapuram |
| Gurgaon            |
| Bhubaneswar        |
| Kanpur             |
| Guwahati           |
| Ludhiana           |
| Lucknow            |
| Vadodara           |
| Bangalore          |
| Chennai            |
+--------------------+
29 rows in set (0.00 sec)

-- Q6. Find the 5 most expensive products from the products table.
Query:
mysql> select * from products order by price desc limit 5;
+------------+-----------+----------------------+---------------------------------------------------------+----------+----------------+
| product_id | seller_id | product_name         | description                                             | price    | stock_quantity |
+------------+-----------+----------------------+---------------------------------------------------------+----------+----------------+
|         33 |         9 | iPhone 15            | Apple smartphone with 128GB storage                     | 59999.00 |             15 |
|          1 |         1 | Dell Inspiron Laptop | 15-inch laptop with Intel Core i5 processor and 8GB RAM | 52999.00 |             25 |
|         35 |         9 | Samsung Smart TV     | 43-inch 4K Ultra HD Smart LED TV                        | 32999.00 |             12 |
|         43 |        12 | Sofa Set             | Three-seater modern fabric sofa                         | 24999.00 |              8 |
|         34 |         9 | Samsung Galaxy M35   | 5G smartphone with 128GB storage                        | 18999.00 |             30 |
+------------+-----------+----------------------+---------------------------------------------------------+----------+----------------+
5 rows in set (0.04 sec)

-- Q7. Find all customers whose names start with the letter 'A'.
Query:
mysql> select * from customers where customer_name like 'A%' ;
+-------------+---------------+--------------------+--------+---------------+-------------+----------------+-------------------+
| customer_id | customer_name | email              | gender | date_of_birth | city        | state          | registration_date |
+-------------+---------------+--------------------+--------+---------------+-------------+----------------+-------------------+
|           1 | Akash More    | akash@gmail.com    | Male   | 1997-04-12    | Pune        | Maharashtra    | 2025-08-10        |
|          10 | Aarohi Mishra | aarohi@gmail.com   | Female | 2002-02-14    | Bhopal      | Madhya Pradesh | 2025-09-25        |
|          18 | Aditi Ghosh   | aditi@gmail.com    | Female | 1996-06-12    | Kolkata     | West Bengal    | 2025-11-05        |
|          25 | Abhishek Das  | abhishek@gmail.com | Male   | 1995-04-18    | Bhubaneswar | Odisha         | 2025-12-10        |
|          30 | Ayesha Khan   | ayesha@gmail.com   | Female | 1999-12-18    | Lucknow     | Uttar Pradesh  | 2026-01-05        |
|          34 | Ananya Bose   | ananya@gmail.com   | Female | 2002-08-29    | Kolkata     | West Bengal    | 2026-01-25        |
|          38 | Aman Gupta    | aman@gmail.com     | Male   | 1995-11-09    | Kolkata     | West Bengal    | 2026-02-15        |
|          42 | Arjun Mehta   | arjun@gmail.com    | Male   | 1998-12-06    | Surat       | Gujarat        | 2026-03-05        |
|          46 | Aditya Rao    | aditya@gmail.com   | Male   | 1996-05-11    | Hyderabad   | Telangana      | 2026-03-25        |
|          49 | Anjali Das    | anjali@gmail.com   | Female | 1999-11-23    | Bhubaneswar | Odisha         | 2026-04-02        |
+-------------+---------------+--------------------+--------+---------------+-------------+----------------+-------------------+
10 rows in set (0.00 sec)

-- Q8. Find products whose stock quantity is between 10 and 50.
Query:
mysql> select * from products where stock_quantity between 10 and 50 ;
+------------+-----------+-----------------------+---------------------------------------------------------+----------+----------------+
| product_id | seller_id | product_name          | description                                             | price    | stock_quantity |
+------------+-----------+-----------------------+---------------------------------------------------------+----------+----------------+
|          1 |         1 | Dell Inspiron Laptop  | 15-inch laptop with Intel Core i5 processor and 8GB RAM | 52999.00 |             25 |
|          4 |         1 | Samsung Monitor       | 24-inch Full HD LED monitor                             |  8999.00 |             30 |
|          8 |         2 | Women Summer Dress    | Floral printed summer dress                             |  1899.00 |             40 |
|          9 |         3 | Office Chair          | Adjustable ergonomic office chair                       |  5999.00 |             20 |
|         10 |         3 | Study Table           | Wooden study table with storage drawer                  |  4499.00 |             35 |
|         11 |         3 | Bookshelf             | Five-shelf wooden bookshelf                             |  3499.00 |             18 |
|         17 |         5 | Women Saree           | Traditional silk blend saree                            |  2499.00 |             45 |
|         19 |         5 | Sports Jacket         | Lightweight jacket for outdoor activities               |  2199.00 |             35 |
|         21 |         6 | Cricket Bat           | English willow cricket bat                              |  2499.00 |             30 |
|         24 |         6 | Dumbbell Set          | Pair of adjustable fitness dumbbells                    |  1999.00 |             45 |
|         26 |         7 | Data Science Handbook | Introduction to data science and analytics              |   899.00 |             50 |
|         28 |         7 | Physics Fundamentals  | Fundamental concepts of physics                         |   699.00 |             40 |
|         29 |         8 | Pressure Cooker       | 5-litre stainless steel pressure cooker                 |  1899.00 |             35 |
|         30 |         8 | Mixer Grinder         | 750W mixer grinder with three jars                      |  2799.00 |             25 |
|         32 |         8 | Dinner Set            | 24-piece ceramic dinner set                             |  1499.00 |             45 |
|         33 |         9 | iPhone 15             | Apple smartphone with 128GB storage                     | 59999.00 |             15 |
|         34 |         9 | Samsung Galaxy M35    | 5G smartphone with 128GB storage                        | 18999.00 |             30 |
|         35 |         9 | Samsung Smart TV      | 43-inch 4K Ultra HD Smart LED TV                        | 32999.00 |             12 |
|         36 |        10 | Running Shoes         | Lightweight running shoes for men                       |  2999.00 |             50 |
|         38 |        10 | Travel Bag            | Large-capacity travel duffel bag                        |  1999.00 |             40 |
|         40 |        11 | Sony Headphones       | Wireless over-ear noise-cancelling headphones           |  3499.00 |             25 |
|         41 |        11 | LED Projector         | Full HD portable LED projector                          | 12999.00 |             10 |
|         44 |        12 | Wooden Dining Table   | Six-seater wooden dining table                          | 14999.00 |             12 |
|         46 |        13 | Football Shoes        | Professional football shoes                             |  2499.00 |             35 |
+------------+-----------+-----------------------+---------------------------------------------------------+----------+----------------+
24 rows in set (0.02 sec)

-- Q9. Display all orders of jan-2026.
Query:
mysql> select * from orders where order_date between '2026-01-01' and '2026-02-01';
+----------+-------------+------------+---------------------+------------+--------------+
| order_id | customer_id | address_id | order_date          | status     | total_amount |
+----------+-------------+------------+---------------------+------------+--------------+
|        3 |          49 |         53 | 2026-01-11 10:30:00 | Shipped    |      2499.00 |
|        8 |          20 |         24 | 2026-01-11 16:50:00 | Delivered  |      1899.00 |
|       22 |          12 |         15 | 2026-01-23 15:50:00 | Processing |      1198.00 |
|       25 |          22 |         26 | 2026-01-14 19:10:00 | Delivered  |      5999.00 |
|       30 |          13 |         16 | 2026-01-11 17:40:00 | Delivered  |       399.00 |
|       31 |          49 |         53 | 2026-01-20 18:50:00 | Delivered  |       999.00 |
|       33 |          20 |         61 | 2026-01-24 15:00:00 | Delivered  |     29998.00 |
|       40 |           2 |          4 | 2026-01-26 14:00:00 | Delivered  |      1598.00 |
|       80 |           2 |          3 | 2026-01-19 19:00:00 | Cancelled  |      2897.00 |
+----------+-------------+------------+---------------------+------------+--------------+
9 rows in set (0.01 sec)

-- Q10. Count the total number of customers registered in the customers table.
Query:
mysql> select count(*) as total_customers from customers;
+-----------------+
| total_customers |
+-----------------+
|              50 |
+-----------------+
1 row in set (0.03 sec)

-- Q11. Find the average price of all products.
Query:
mysql> select avg(price) as average_product_price from products;
+-----------------------+
| average_product_price |
+-----------------------+
|           5961.000000 |
+-----------------------+
1 row in set (0.04 sec)

-- Q12. Find the minimum and maximum product prices.
Query:
mysql> select min(price) as mimimum_product_price,max(price) as maximum_product_price from products;
+-----------------------+-----------------------+
| mimimum_product_price | maximum_product_price |
+-----------------------+-----------------------+
|                299.00 |              59999.00 |
+-----------------------+-----------------------+
1 row in set (0.01 sec)

-- Q13. Find total number of returned products.
Query:
mysql> select count(*) as total_returned_products from returns;
+-------------------------+
| total_returned_products |
+-------------------------+
|                      15 |
+-------------------------+
1 row in set (0.01 sec)

-- Q14. Find how many products got 5 star rating.
Query:
mysql> select count(*) as total_5_star_products from reviews where rating = 5 ;
+-----------------------+
| total_5_star_products |
+-----------------------+
|                     5 |
+-----------------------+
1 row in set (0.03 sec)

-- Q15. Find customers with multiple addresses.
Query:
mysql> select customer_id from addresses group by customer_id having count(customer_id)>1;
+-------------+
| customer_id |
+-------------+
|           1 |
|           2 |
|           3 |
|           4 |
|           5 |
|           6 |
|           8 |
|          10 |
|          12 |
|          15 |
|          20 |
|          25 |
|          30 |
|          35 |
+-------------+
14 rows in set (0.00 sec)

-- Q16. Find the total number of orders placed by each customer. Display customer ID, customer name and total orders.
Query:
mysql> select customers.customer_id,customer_name,count(orders.customer_id) as total_orders
    -> from customers left join orders on
    -> customers.customer_id = orders.customer_id
    -> group by customers.customer_id;
+-------------+------------------+--------------+
| customer_id | customer_name    | total_orders |
+-------------+------------------+--------------+
|           1 | Akash More       |            3 |
|           2 | Riya Deshmukh    |            3 |
|           3 | Varun Malhotra   |            1 |
|           4 | Isha Kapoor      |            0 |
|           5 | Nikhil Pawar     |            3 |
|           6 | Simran Kaur      |            2 |
|           7 | Dev Patel        |            2 |
|           8 | Tanvi Sinha      |            3 |
|           9 | Manish Yadav     |            3 |
|          10 | Aarohi Mishra    |            2 |
|          11 | Siddharth Rao    |            0 |
|          12 | Nisha Menon      |            2 |
|          13 | Yash Thakur      |            3 |
|          14 | Diya Banerjee    |            3 |
|          15 | Harsh Jain       |            3 |
|          16 | Mansi Chavan     |            2 |
|          17 | Pranav Shetty    |            2 |
|          18 | Aditi Ghosh      |            0 |
|          19 | Ritesh Soni      |            3 |
|          20 | Sakshi Reddy     |            4 |
|          21 | Omkar Jadhav     |            4 |
|          22 | Pallavi Nair     |            2 |
|          23 | Kunal Arora      |            3 |
|          24 | Shreya Mukherjee |            2 |
|          25 | Abhishek Das     |            1 |
|          26 | Radhika Pillai   |            0 |
|          27 | Saurabh Tiwari   |            2 |
|          28 | Kritika Bose     |            3 |
|          29 | Mohit Bansal     |            2 |
|          30 | Ayesha Khan      |            3 |
|          31 | Gaurav Kulkarni  |            2 |
|          32 | Ritika Sharma    |            1 |
|          33 | Dhruv Shah       |            0 |
|          34 | Ananya Bose      |            4 |
|          35 | Sanket Patil     |            1 |
|          36 | Rahul Verma      |            3 |
|          37 | Neha Joshi       |            3 |
|          38 | Aman Gupta       |            4 |
|          39 | Pooja Nair       |            0 |
|          40 | Vikram Singh     |            2 |
|          41 | Sneha Kulkarni   |            2 |
|          42 | Arjun Mehta      |            4 |
|          43 | Kavya Iyer       |            1 |
|          44 | Rohan Desai      |            0 |
|          45 | Meera Shah       |            2 |
|          46 | Aditya Rao       |            2 |
|          47 | Priya Malhotra   |            0 |
|          48 | Karan Patel      |            0 |
|          49 | Anjali Das       |            3 |
|          50 | Sahil Kapoor     |            0 |
+-------------+------------------+--------------+
50 rows in set (0.12 sec)

-- Q17. Find the top 10 customers who have spent the most money on orders. Display customer name and total spending.
Query:
mysql> select customer_name,sum(total_amount) as total_spending
    -> from customers inner join orders on
    -> customers.customer_id = orders.customer_id
    -> group by customer_name
    -> order by sum(total_amount) desc limit 10;
+---------------+----------------+
| customer_name | total_spending |
+---------------+----------------+
| Sakshi Reddy  |       44493.00 |
| Neha Joshi    |       36295.00 |
| Tanvi Sinha   |       34795.00 |
| Mohit Bansal  |       28796.00 |
| Nikhil Pawar  |       19893.00 |
| Ananya Bose   |       18192.00 |
| Rahul Verma   |       17693.00 |
| Pranav Shetty |       16995.00 |
| Diya Banerjee |       14295.00 |
| Aman Gupta    |       13795.00 |
+---------------+----------------+
10 rows in set (0.02 sec)

-- Q18. Display each seller's name, total number of products and total stock quantity. 
Query:
mysql> select seller_name,count(products.seller_id)as total_products,sum(stock_quantity) as total_stock
    -> from sellers left join products on
    -> sellers.seller_id = products.seller_id
    -> group by seller_name;
+-----------------+----------------+-------------+
| seller_name     | total_products | total_stock |
+-----------------+----------------+-------------+
| Tech World      |              4 |         240 |
| Fashion Hub     |              4 |         275 |
| Home Essentials |              4 |         148 |
| Gadget Zone     |              4 |         370 |
| Style Avenue    |              4 |         390 |
| Sports Central  |              4 |         255 |
| Book Paradise   |              4 |         250 |
| Kitchen Kart    |              4 |         165 |
| Mobile Mart     |              3 |          57 |
| Urban Trends    |              4 |         240 |
| Digital Store   |              3 |          90 |
| Comfort Living  |              3 |          90 |
| FitLife Store   |              2 |         135 |
| Smart Shopping  |              2 |         210 |
| Elite Products  |              1 |          75 |
+-----------------+----------------+-------------+
15 rows in set (0.09 sec)

--Q19. Find products that have never been ordered. Display product ID, product name and seller name.
Query:
mysql> select products.product_id,product_name,seller_name
    -> from products inner join sellers on products.seller_id = sellers.seller_id
    -> left join order_items on order_items.product_id = products.product_id
    -> where order_items.product_id is null;
+------------+----------------------+----------------+
| product_id | product_name         | seller_name    |
+------------+----------------------+----------------+
|          1 | Dell Inspiron Laptop | Tech World     |
|          6 | Women Kurti          | Fashion Hub    |
|         17 | Women Saree          | Style Avenue   |
|         33 | iPhone 15            | Mobile Mart    |
|         34 | Samsung Galaxy M35   | Mobile Mart    |
|         35 | Samsung Smart TV     | Mobile Mart    |
|         41 | LED Projector        | Digital Store  |
|         47 | Resistance Bands     | FitLife Store  |
|         48 | Sunscreen SPF 50     | Smart Shopping |
|         49 | Face Wash            | Smart Shopping |
|         50 | Water Bottle         | Elite Products |
+------------+----------------------+----------------+
11 rows in set (0.09 sec)


--Q20. Find the top 10 best-selling products based on total quantity sold. Display product id,product name, seller name and total quantity sold.
Query:
mysql> select products.product_id,product_name,seller_name,sum(order_items.quantity) as total_quantity_sold
    -> from products inner join sellers on products.seller_id = sellers.seller_id
    -> inner join order_items on order_items.product_id = products.product_id
    -> group by products.product_id,product_name,seller_name
    -> order by sum(order_items.quantity) desc limit 10;
+------------+------------------+-----------------+---------------------+
| product_id | product_name     | seller_name     | total_quantity_sold |
+------------+------------------+-----------------+---------------------+
|         40 | Sony Headphones  | Digital Store   |                  11 |
|         30 | Mixer Grinder    | Kitchen Kart    |                  11 |
|         12 | Wall Clock       | Home Essentials |                   9 |
|          5 | Men Casual Shirt | Fashion Hub     |                   8 |
|         31 | Electric Kettle  | Kitchen Kart    |                   7 |
|         21 | Cricket Bat      | Sports Central  |                   6 |
|          4 | Samsung Monitor  | Tech World      |                   6 |
|         39 | Leather Wallet   | Urban Trends    |                   6 |
|         19 | Sports Jacket    | Style Avenue    |                   6 |
|         18 | Cotton T-Shirt   | Style Avenue    |                   6 |
+------------+------------------+-----------------+---------------------+
10 rows in set (0.10 sec)

--Q21. Calculate total revenue generated by each seller. Display seller name and total revenue.
Query:
mysql> select seller_name,sum(subtotal) as total_revenue
    -> from sellers left join products on
    -> sellers.seller_id = products.seller_id
    -> left join order_items on
    -> products.product_id = order_items.product_id
    -> group by seller_name;
+-----------------+---------------+
| seller_name     | total_revenue |
+-----------------+---------------+
| Tech World      |      62188.00 |
| Fashion Hub     |      21184.00 |
| Home Essentials |      70178.00 |
| Gadget Zone     |      18489.00 |
| Style Avenue    |      18582.00 |
| Sports Central  |      23087.00 |
| Book Paradise   |      10885.00 |
| Kitchen Kart    |      51374.00 |
| Mobile Mart     |          NULL |
| Urban Trends    |      19088.00 |
| Digital Store   |      40488.00 |
| Comfort Living  |     113891.00 |
| FitLife Store   |       2499.00 |
| Smart Shopping  |          NULL |
| Elite Products  |          NULL |
+-----------------+---------------+
15 rows in set (0.22 sec)

--Q22. Find customers who have placed more than 3 orders and have spent more than ₹10,000.
Query:
mysql> select customer_name,count(orders.customer_id) as total_orders,sum(total_amount) as total_spendings
    -> from customers inner join orders on customers.customer_id = orders.customer_id
    -> group by customer_name having count(orders.customer_id)>3 and sum(total_amount)>10000;
+---------------+--------------+-----------------+
| customer_name | total_orders | total_spendings |
+---------------+--------------+-----------------+
| Sakshi Reddy  |            4 |        44493.00 |
| Ananya Bose   |            4 |        18192.00 |
| Aman Gupta    |            4 |        13795.00 |
+---------------+--------------+-----------------+
3 rows in set (0.11 sec)

--Q23. Find sellers whose products have generated more than ₹50,000 in sales.
Query:
mysql> select seller_name,sum(subtotal) as total_revenue
    -> from sellers inner join products on sellers.seller_id = products.seller_id
    -> inner join order_items on products.product_id = order_items.product_id
    -> group by seller_name having sum(subtotal) > 50000 ;
+-----------------+---------------+
| seller_name     | total_revenue |
+-----------------+---------------+
| Tech World      |      62188.00 |
| Home Essentials |      70178.00 |
| Kitchen Kart    |      51374.00 |
| Comfort Living  |     113891.00 |
+-----------------+---------------+
4 rows in set (0.17 sec)

--Q24. Find products whose price is higher than the average price of all products.
Query:
mysql> select * from products where price >(select avg(price) from products);
+------------+-----------+----------------------+---------------------------------------------------------+----------+----------------+
| product_id | seller_id | product_name         | description                                             | price    | stock_quantity |
+------------+-----------+----------------------+---------------------------------------------------------+----------+----------------+
|          1 |         1 | Dell Inspiron Laptop | 15-inch laptop with Intel Core i5 processor and 8GB RAM | 52999.00 |             25 |
|          4 |         1 | Samsung Monitor      | 24-inch Full HD LED monitor                             |  8999.00 |             30 |
|          9 |         3 | Office Chair         | Adjustable ergonomic office chair                       |  5999.00 |             20 |
|         33 |         9 | iPhone 15            | Apple smartphone with 128GB storage                     | 59999.00 |             15 |
|         34 |         9 | Samsung Galaxy M35   | 5G smartphone with 128GB storage                        | 18999.00 |             30 |
|         35 |         9 | Samsung Smart TV     | 43-inch 4K Ultra HD Smart LED TV                        | 32999.00 |             12 |
|         41 |        11 | LED Projector        | Full HD portable LED projector                          | 12999.00 |             10 |
|         43 |        12 | Sofa Set             | Three-seater modern fabric sofa                         | 24999.00 |              8 |
|         44 |        12 | Wooden Dining Table  | Six-seater wooden dining table                          | 14999.00 |             12 |
+------------+-----------+----------------------+---------------------------------------------------------+----------+----------------+
9 rows in set (0.05 sec)

--Q25. Find customers who have never placed an order.
Query:
mysql> select * from customers where customer_id not in (select customer_id from orders);
+-------------+----------------+---------------------+--------+---------------+------------+-------------+-------------------+
| customer_id | customer_name  | email               | gender | date_of_birth | city       | state       | registration_date |
+-------------+----------------+---------------------+--------+---------------+------------+-------------+-------------------+
|           4 | Isha Kapoor    | isha@gmail.com      | Female | 1999-09-11    | Chandigarh | Punjab      | 2025-08-25        |
|          11 | Siddharth Rao  | siddharth@gmail.com | Male   | 1996-08-07    | Hyderabad  | Telangana   | 2025-10-01        |
|          18 | Aditi Ghosh    | aditi@gmail.com     | Female | 1996-06-12    | Kolkata    | West Bengal | 2025-11-05        |
|          26 | Radhika Pillai | radhika@gmail.com   | Female | 1998-10-27    | Kochi      | Kerala      | 2025-12-15        |
|          33 | Dhruv Shah     | dhruv@gmail.com     | Male   | 1998-06-16    | Vadodara   | Gujarat     | 2026-01-20        |
|          39 | Pooja Nair     | pooja@gmail.com     | Female | 1999-02-17    | Kochi      | Kerala      | 2026-02-20        |
|          44 | Rohan Desai    | rohan@gmail.com     | Male   | 1994-10-19    | Ahmedabad  | Gujarat     | 2026-03-15        |
|          47 | Priya Malhotra | priya@gmail.com     | Female | 2002-09-16    | Mumbai     | Maharashtra | 2026-03-28        |
|          48 | Karan Patel    | karan@gmail.com     | Male   | 1995-02-08    | Delhi      | Delhi       | 2026-03-30        |
|          50 | Sahil Kapoor   | sahil@gmail.com     | Male   | 1998-07-05    | Pune       | Maharashtra | 2026-04-05        |
+-------------+----------------+---------------------+--------+---------------+------------+-------------+-------------------+
10 rows in set (0.18 sec)

--Q26. Find customers who have placed at least one order with an amount greater than the average order amount.
Query:
mysql> select customer_name from customers
    -> inner join orders on customers.customer_id = orders.customer_id
    -> where total_amount >
    -> (select avg(total_amount) from orders);
+-----------------+
| customer_name   |
+-----------------+
| Nikhil Pawar    |
| Rahul Verma     |
| Diya Banerjee   |
| Saurabh Tiwari  |
| Pallavi Nair    |
| Mohit Bansal    |
| Sakshi Reddy    |
| Pranav Shetty   |
| Sakshi Reddy    |
| Aditya Rao      |
| Gaurav Kulkarni |
| Nikhil Pawar    |
| Aditya Rao      |
| Yash Thakur     |
| Tanvi Sinha     |
| Neha Joshi      |
| Pranav Shetty   |
| Akash More      |
| Varun Malhotra  |
| Ritesh Soni     |
| Aarohi Mishra   |
| Rahul Verma     |
| Neha Joshi      |
| Rahul Verma     |
| Dev Patel       |
| Ananya Bose     |
| Harsh Jain      |
| Aman Gupta      |
| Abhishek Das    |
+-----------------+
29 rows in set (0.06 sec)

--Q27. Find the second-highest-priced product without using LIMIT.
Query:
mysql> select product_name,price from products
    -> where price = ( select max(price) from products where price <
    -> (select max(price) from products));
+----------------------+----------+
| product_name         | price    |
+----------------------+----------+
| Dell Inspiron Laptop | 52999.00 |
+----------------------+----------+
1 row in set (0.05 sec)

--Q28. Find products whose price is higher than the average price of products belonging to the same seller.
Query:
mysql> select product_name,seller_id,price
    -> from products as p1
    -> where price >
    -> (select avg(price) from products as p2 where p1.seller_id = p2. seller_id);
+-----------------------+-----------+----------+
| product_name          | seller_id | price    |
+-----------------------+-----------+----------+
| Dell Inspiron Laptop  |         1 | 52999.00 |
| Men Jeans             |         2 |  1499.00 |
| Women Summer Dress    |         2 |  1899.00 |
| Office Chair          |         3 |  5999.00 |
| Study Table           |         3 |  4499.00 |
| Smart Watch           |         4 |  2999.00 |
| Women Saree           |         5 |  2499.00 |
| Sports Jacket         |         5 |  2199.00 |
| Cricket Bat           |         6 |  2499.00 |
| Dumbbell Set          |         6 |  1999.00 |
| Data Science Handbook |         7 |   899.00 |
| Physics Fundamentals  |         7 |   699.00 |
| Pressure Cooker       |         8 |  1899.00 |
| Mixer Grinder         |         8 |  2799.00 |
| iPhone 15             |         9 | 59999.00 |
| Running Shoes         |        10 |  2999.00 |
| Travel Bag            |        10 |  1999.00 |
| LED Projector         |        11 | 12999.00 |
| Sofa Set              |        12 | 24999.00 |
| Wooden Dining Table   |        12 | 14999.00 |
| Football Shoes        |        13 |  2499.00 |
| Sunscreen SPF 50      |        14 |   499.00 |
+-----------------------+-----------+----------+
22 rows in set (0.02 sec)

--Q29. Find customers who have successfully completed all their payments for their orders.
Query:
mysql> select customer_name
    -> from customers inner join orders on
    -> customers.customer_id = orders.customer_id
    -> inner join payments on
    -> payments.order_id = orders.order_id
    -> group by customers.customer_id,customer_name
    -> having count(distinct orders.order_id)=
    -> count(distinct case when payment_status = 'successful' then orders.order_id end);
+----------------+
| customer_name  |
+----------------+
| Akash More     |
| Varun Malhotra |
| Nikhil Pawar   |
| Simran Kaur    |
| Tanvi Sinha    |
| Manish Yadav   |
| Aarohi Mishra  |
| Nisha Menon    |
| Yash Thakur    |
| Harsh Jain     |
| Mansi Chavan   |
| Pranav Shetty  |
| Pallavi Nair   |
| Kunal Arora    |
| Abhishek Das   |
| Saurabh Tiwari |
| Kritika Bose   |
| Mohit Bansal   |
| Ayesha Khan    |
| Ritika Sharma  |
| Sanket Patil   |
| Rahul Verma    |
| Neha Joshi     |
| Vikram Singh   |
| Kavya Iyer     |
+----------------+
25 rows in set (0.09 sec)

--Q30. Find sellers who have no products listed in the products table.
Query:
mysql> select sellers.seller_id,seller_name
    -> from sellers left join products on
    -> sellers.seller_id = products.seller_id
    -> where products.product_id is null;
Empty set (0.01 sec)

--Q31. Calculate the total revenue generated each month. Display year, month and monthly revenue.
Query:
mysql> with revenue as (
    -> select year(order_date) as year,month(order_date) as month, total_amount from orders)
    -> select month,year,sum(total_amount) as monthly_revenue from revenue
    -> group by year,month
    -> order by year,month;
+-------+------+-----------------+
| month | year | monthly_revenue |
+-------+------+-----------------+
|     7 | 2025 |        16594.00 |
|     8 | 2025 |        11692.00 |
|     9 | 2025 |        15392.00 |
|    10 | 2025 |        43281.00 |
|    11 | 2025 |         2598.00 |
|    12 | 2025 |        47088.00 |
|     1 | 2026 |        47486.00 |
|     2 | 2026 |        13790.00 |
|     3 | 2026 |        16791.00 |
|     4 | 2026 |        33488.00 |
|     5 | 2026 |        45194.00 |
|     6 | 2026 |        23092.00 |
|     7 | 2026 |        12693.00 |
|     8 | 2026 |        19291.00 |
|     9 | 2026 |        43883.00 |
|    10 | 2026 |        39689.00 |
|    11 | 2026 |        19891.00 |
+-------+------+-----------------+
17 rows in set (0.25 sec)

--Q32. Find customers whose total spending is greater than the average spending per customer.
Query:
mysql>  with spendings as(
    -> select customers.customer_id,customer_name,sum(total_amount) as total_spendings
    -> from customers inner join orders
    -> on customers.customer_id = orders.customer_id
    -> group by customers.customer_id,customer_name),
    -> average_spendings as(
    -> select avg(total_spendings) as avg_spending from spendings)
    -> select customer_id,customer_name,total_spendings
    -> from spendings
    -> where total_spendings >
    -> (select avg_spending from average_spendings);
+-------------+-----------------+-----------------+
| customer_id | customer_name   | total_spendings |
+-------------+-----------------+-----------------+
|          20 | Sakshi Reddy    |        44493.00 |
|          31 | Gaurav Kulkarni |        11998.00 |
|           5 | Nikhil Pawar    |        19893.00 |
|           1 | Akash More      |        11994.00 |
|          14 | Diya Banerjee   |        14295.00 |
|          36 | Rahul Verma     |        17693.00 |
|           8 | Tanvi Sinha     |        34795.00 |
|          29 | Mohit Bansal    |        28796.00 |
|          34 | Ananya Bose     |        18192.00 |
|          17 | Pranav Shetty   |        16995.00 |
|          46 | Aditya Rao      |        12596.00 |
|          37 | Neha Joshi      |        36295.00 |
|          15 | Harsh Jain      |        11895.00 |
|          38 | Aman Gupta      |        13795.00 |
+-------------+-----------------+-----------------+
14 rows in set (0.12 sec)

--Q33. Find the percentage contribution of each seller to the overall sales revenue.
Query:
mysql> with seller_revenue as(
    -> select sellers.seller_id,seller_name,sum(subtotal) as seller_total_revenue
    -> from sellers left join products
    -> on sellers.seller_id = products.seller_id
    -> left join order_items
    -> on products.product_id = order_items.product_id
    -> group by
    -> sellers.seller_id , seller_name),
    -> total_revenue as (
    -> select sum(subtotal) as total_rev from order_items)
    -> select seller_id,seller_name,seller_total_revenue,round((seller_total_revenue/total_rev)*100,2) as sellers_contribution_in_percentage
    -> from seller_revenue cross join total_revenue;
+-----------+-----------------+----------------------+------------------------------------+
| seller_id | seller_name     | seller_total_revenue | sellers_contribution_in_percentage |
+-----------+-----------------+----------------------+------------------------------------+
|         1 | Tech World      |             62188.00 |                              13.76 |
|         2 | Fashion Hub     |             21184.00 |                               4.69 |
|         3 | Home Essentials |             70178.00 |                              15.53 |
|         4 | Gadget Zone     |             18489.00 |                               4.09 |
|         5 | Style Avenue    |             18582.00 |                               4.11 |
|         6 | Sports Central  |             23087.00 |                               5.11 |
|         7 | Book Paradise   |             10885.00 |                               2.41 |
|         8 | Kitchen Kart    |             51374.00 |                              11.37 |
|         9 | Mobile Mart     |                 NULL |                               NULL |
|        10 | Urban Trends    |             19088.00 |                               4.22 |
|        11 | Digital Store   |             40488.00 |                               8.96 |
|        12 | Comfort Living  |            113891.00 |                              25.20 |
|        13 | FitLife Store   |              2499.00 |                               0.55 |
|        14 | Smart Shopping  |                 NULL |                               NULL |
|        15 | Elite Products  |                 NULL |                               NULL |
+-----------+-----------------+----------------------+------------------------------------+
15 rows in set (0.24 sec)

--Q34. Identify customers who placed their first order in each year.
Query:
mysql> with first_order as(
    -> select customer_id,min(order_date) as first_order_date
    -> from orders
    -> group by customer_id )
    -> select year(first_order_date) as order_year,
    -> first_order.customer_id,customer_name,first_order_date
    -> from first_order
    -> inner join customers on
    -> first_order.customer_id = customers.customer_id
    -> order by order_year,first_order_date;
+------------+-------------+------------------+---------------------+
| order_year | customer_id | customer_name    | first_order_date    |
+------------+-------------+------------------+---------------------+
|       2025 |          19 | Ritesh Soni      | 2025-07-06 18:50:00 |
|       2025 |          22 | Pallavi Nair     | 2025-07-10 18:00:00 |
|       2025 |          42 | Arjun Mehta      | 2025-07-20 13:50:00 |
|       2025 |          30 | Ayesha Khan      | 2025-07-24 19:40:00 |
|       2025 |          15 | Harsh Jain       | 2025-07-28 10:30:00 |
|       2025 |           3 | Varun Malhotra   | 2025-08-07 17:50:00 |
|       2025 |          45 | Meera Shah       | 2025-08-12 13:30:00 |
|       2025 |          10 | Aarohi Mishra    | 2025-08-25 19:20:00 |
|       2025 |           9 | Manish Yadav     | 2025-09-03 10:40:00 |
|       2025 |          21 | Omkar Jadhav     | 2025-09-06 11:30:00 |
|       2025 |          16 | Mansi Chavan     | 2025-09-15 10:00:00 |
|       2025 |          14 | Diya Banerjee    | 2025-09-27 11:00:00 |
|       2025 |          38 | Aman Gupta       | 2025-10-01 18:10:00 |
|       2025 |          41 | Sneha Kulkarni   | 2025-10-06 14:00:00 |
|       2025 |          29 | Mohit Bansal     | 2025-10-08 19:20:00 |
|       2025 |          23 | Kunal Arora      | 2025-10-12 09:20:00 |
|       2025 |          20 | Sakshi Reddy     | 2025-10-16 13:40:00 |
|       2025 |          36 | Rahul Verma      | 2025-10-21 12:30:00 |
|       2025 |          27 | Saurabh Tiwari   | 2025-12-15 17:20:00 |
|       2025 |           6 | Simran Kaur      | 2025-12-21 14:20:00 |
|       2025 |          40 | Vikram Singh     | 2025-12-23 16:10:00 |
|       2025 |           8 | Tanvi Sinha      | 2025-12-27 13:50:00 |
|       2025 |          13 | Yash Thakur      | 2025-12-28 19:50:00 |
|       2026 |          49 | Anjali Das       | 2026-01-11 10:30:00 |
|       2026 |           2 | Riya Deshmukh    | 2026-01-19 19:00:00 |
|       2026 |          12 | Nisha Menon      | 2026-01-23 15:50:00 |
|       2026 |          34 | Ananya Bose      | 2026-02-01 11:50:00 |
|       2026 |          24 | Shreya Mukherjee | 2026-02-03 18:10:00 |
|       2026 |           1 | Akash More       | 2026-02-22 10:40:00 |
|       2026 |           5 | Nikhil Pawar     | 2026-03-31 09:50:00 |
|       2026 |          37 | Neha Joshi       | 2026-04-13 09:00:00 |
|       2026 |          46 | Aditya Rao       | 2026-04-14 13:40:00 |
|       2026 |          32 | Ritika Sharma    | 2026-04-17 15:10:00 |
|       2026 |          25 | Abhishek Das     | 2026-05-13 11:40:00 |
|       2026 |          17 | Pranav Shetty    | 2026-05-18 15:50:00 |
|       2026 |           7 | Dev Patel        | 2026-05-21 15:20:00 |
|       2026 |          28 | Kritika Bose     | 2026-06-06 09:40:00 |
|       2026 |          31 | Gaurav Kulkarni  | 2026-06-18 14:20:00 |
|       2026 |          43 | Kavya Iyer       | 2026-09-18 10:10:00 |
|       2026 |          35 | Sanket Patil     | 2026-11-30 14:50:00 |
+------------+-------------+------------------+---------------------+
40 rows in set (0.10 sec)

--Q35. Find the top 3 customers by total spending in each city.
Query:
mysql> with customer_spending as(
    -> select customers.customer_id,customer_name,city,sum(total_amount) as total_spendings
    -> from customers inner join orders on
    -> customers.customer_id = orders.customer_id
    -> group by customers.customer_id,customer_name,city),
    -> ranked_customers as(
    -> select customer_id,customer_name,city,total_spendings,
    -> dense_rank() over(partition by city order by total_spendings desc)
    -> as spending_rank from customer_spending)
    -> select customer_id,customer_name,city,total_spendings,spending_rank
    -> from ranked_customers
    -> where spending_rank <= 3
    -> order by city,spending_rank;
+-------------+-----------------+--------------------+-----------------+---------------+
| customer_id | customer_name   | city               | total_spendings | spending_rank |
+-------------+-----------------+--------------------+-----------------+---------------+
|           7 | Dev Patel       | Ahmedabad          |         9698.00 |             1 |
|           6 | Simran Kaur     | Amritsar           |         2396.00 |             1 |
|          41 | Sneha Kulkarni  | Bangalore          |         3196.00 |             1 |
|          10 | Aarohi Mishra   | Bhopal             |         6097.00 |             1 |
|          25 | Abhishek Das    | Bhubaneswar        |         8999.00 |             1 |
|          49 | Anjali Das      | Bhubaneswar        |         6297.00 |             2 |
|          43 | Kavya Iyer      | Chennai            |         1499.00 |             1 |
|           3 | Varun Malhotra  | Delhi              |         7897.00 |             1 |
|          32 | Ritika Sharma   | Delhi              |          899.00 |             2 |
|          37 | Neha Joshi      | Gurgaon            |        36295.00 |             1 |
|          23 | Kunal Arora     | Gurgaon            |         5995.00 |             2 |
|          28 | Kritika Bose    | Guwahati           |         7295.00 |             1 |
|          20 | Sakshi Reddy    | Hyderabad          |        44493.00 |             1 |
|          46 | Aditya Rao      | Hyderabad          |        12596.00 |             2 |
|          13 | Yash Thakur     | Indore             |         7896.00 |             1 |
|          15 | Harsh Jain      | Jaipur             |        11895.00 |             1 |
|          45 | Meera Shah      | Jaipur             |         3296.00 |             2 |
|          27 | Saurabh Tiwari  | Kanpur             |        10896.00 |             1 |
|          40 | Vikram Singh    | Kanpur             |         7496.00 |             2 |
|          12 | Nisha Menon     | Kochi              |         2097.00 |             1 |
|          16 | Mansi Chavan    | Kolhapur           |         3497.00 |             1 |
|          34 | Ananya Bose     | Kolkata            |        18192.00 |             1 |
|          14 | Diya Banerjee   | Kolkata            |        14295.00 |             2 |
|          38 | Aman Gupta      | Kolkata            |        13795.00 |             3 |
|          30 | Ayesha Khan     | Lucknow            |         9495.00 |             1 |
|          29 | Mohit Bansal    | Ludhiana           |        28796.00 |             1 |
|          17 | Pranav Shetty   | Mangalore          |        16995.00 |             1 |
|           2 | Riya Deshmukh   | Mumbai             |         6292.00 |             1 |
|           5 | Nikhil Pawar    | Nashik             |        19893.00 |             1 |
|           9 | Manish Yadav    | Noida              |         7495.00 |             1 |
|           8 | Tanvi Sinha     | Patna              |        34795.00 |             1 |
|          36 | Rahul Verma     | Pune               |        17693.00 |             1 |
|          31 | Gaurav Kulkarni | Pune               |        11998.00 |             2 |
|           1 | Akash More      | Pune               |        11994.00 |             3 |
|          21 | Omkar Jadhav    | Satara             |         6595.00 |             1 |
|          19 | Ritesh Soni     | Surat              |         8996.00 |             1 |
|          42 | Arjun Mehta     | Surat              |         7896.00 |             2 |
|          22 | Pallavi Nair    | Thiruvananthapuram |         8998.00 |             1 |
+-------------+-----------------+--------------------+-----------------+---------------+
38 rows in set (0.07 sec)

--Q36. Rank all products based on their prices from highest to lowest using RANK().
Query:
mysql> select product_name,price,rank() over(order by price desc) from products;
+-------------------------+----------+----------------------------------+
| product_name            | price    | rank() over(order by price desc) |
+-------------------------+----------+----------------------------------+
| iPhone 15               | 59999.00 |                                1 |
| Dell Inspiron Laptop    | 52999.00 |                                2 |
| Samsung Smart TV        | 32999.00 |                                3 |
| Sofa Set                | 24999.00 |                                4 |
| Samsung Galaxy M35      | 18999.00 |                                5 |
| Wooden Dining Table     | 14999.00 |                                6 |
| LED Projector           | 12999.00 |                                7 |
| Samsung Monitor         |  8999.00 |                                8 |
| Office Chair            |  5999.00 |                                9 |
| Study Table             |  4499.00 |                               10 |
| Sony Headphones         |  3499.00 |                               11 |
| Bookshelf               |  3499.00 |                               11 |
| Running Shoes           |  2999.00 |                               13 |
| Smart Watch             |  2999.00 |                               13 |
| Mixer Grinder           |  2799.00 |                               15 |
| Mechanical Keyboard     |  2499.00 |                               16 |
| Women Saree             |  2499.00 |                               16 |
| Cricket Bat             |  2499.00 |                               16 |
| Football Shoes          |  2499.00 |                               16 |
| Sports Jacket           |  2199.00 |                               20 |
| Travel Bag              |  1999.00 |                               21 |
| Dumbbell Set            |  1999.00 |                               21 |
| Webcam                  |  1999.00 |                               21 |
| Women Summer Dress      |  1899.00 |                               24 |
| Pressure Cooker         |  1899.00 |                               24 |
| Bluetooth Speaker       |  1799.00 |                               26 |
| Power Bank              |  1799.00 |                               26 |
| Men Jeans               |  1499.00 |                               28 |
| Dinner Set              |  1499.00 |                               28 |
| Boat Airdopes 141       |  1299.00 |                               30 |
| Backpack                |  1299.00 |                               30 |
| Bedsheet Set            |  1299.00 |                               30 |
| Electric Kettle         |   999.00 |                               33 |
| Men Casual Shirt        |   999.00 |                               33 |
| Football                |   899.00 |                               35 |
| Data Science Handbook   |   899.00 |                               35 |
| Wall Clock              |   799.00 |                               37 |
| Women Kurti             |   799.00 |                               37 |
| Leather Wallet          |   799.00 |                               37 |
| HP Wireless Mouse       |   799.00 |                               37 |
| Yoga Mat                |   699.00 |                               41 |
| Physics Fundamentals    |   699.00 |                               41 |
| Python Programming Book |   599.00 |                               43 |
| Resistance Bands        |   599.00 |                               43 |
| Cotton T-Shirt          |   499.00 |                               45 |
| SQL Beginner Guide      |   499.00 |                               45 |
| Sunscreen SPF 50        |   499.00 |                               45 |
| Water Bottle            |   499.00 |                               45 |
| Shampoo                 |   399.00 |                               49 |
| Face Wash               |   299.00 |                               50 |
+-------------------------+----------+----------------------------------+
50 rows in set (0.10 sec)

--Q37. Find the top 3 most expensive products for each seller using DENSE_RANK()
Query:
mysql> with ranked_products as(
    -> select sellers.seller_id,seller_name,product_name,price,
    -> dense_rank() over(partition by products.seller_id order by price desc) as product_ranking
    -> from products inner join sellers on
    -> products.seller_id = sellers.seller_id)
    -> select * from ranked_products
    -> where product_ranking <= 3
    -> order by seller_id,product_ranking;
+-----------+-----------------+-------------------------+----------+-----------------+
| seller_id | seller_name     | product_name            | price    | product_ranking |
+-----------+-----------------+-------------------------+----------+-----------------+
|         1 | Tech World      | Dell Inspiron Laptop    | 52999.00 |               1 |
|         1 | Tech World      | Samsung Monitor         |  8999.00 |               2 |
|         1 | Tech World      | Mechanical Keyboard     |  2499.00 |               3 |
|         2 | Fashion Hub     | Women Summer Dress      |  1899.00 |               1 |
|         2 | Fashion Hub     | Men Jeans               |  1499.00 |               2 |
|         2 | Fashion Hub     | Men Casual Shirt        |   999.00 |               3 |
|         3 | Home Essentials | Office Chair            |  5999.00 |               1 |
|         3 | Home Essentials | Study Table             |  4499.00 |               2 |
|         3 | Home Essentials | Bookshelf               |  3499.00 |               3 |
|         4 | Gadget Zone     | Smart Watch             |  2999.00 |               1 |
|         4 | Gadget Zone     | Bluetooth Speaker       |  1799.00 |               2 |
|         4 | Gadget Zone     | Power Bank              |  1799.00 |               2 |
|         4 | Gadget Zone     | Boat Airdopes 141       |  1299.00 |               3 |
|         5 | Style Avenue    | Women Saree             |  2499.00 |               1 |
|         5 | Style Avenue    | Sports Jacket           |  2199.00 |               2 |
|         5 | Style Avenue    | Cotton T-Shirt          |   499.00 |               3 |
|         6 | Sports Central  | Cricket Bat             |  2499.00 |               1 |
|         6 | Sports Central  | Dumbbell Set            |  1999.00 |               2 |
|         6 | Sports Central  | Football                |   899.00 |               3 |
|         7 | Book Paradise   | Data Science Handbook   |   899.00 |               1 |
|         7 | Book Paradise   | Physics Fundamentals    |   699.00 |               2 |
|         7 | Book Paradise   | Python Programming Book |   599.00 |               3 |
|         8 | Kitchen Kart    | Mixer Grinder           |  2799.00 |               1 |
|         8 | Kitchen Kart    | Pressure Cooker         |  1899.00 |               2 |
|         8 | Kitchen Kart    | Dinner Set              |  1499.00 |               3 |
|         9 | Mobile Mart     | iPhone 15               | 59999.00 |               1 |
|         9 | Mobile Mart     | Samsung Smart TV        | 32999.00 |               2 |
|         9 | Mobile Mart     | Samsung Galaxy M35      | 18999.00 |               3 |
|        10 | Urban Trends    | Running Shoes           |  2999.00 |               1 |
|        10 | Urban Trends    | Travel Bag              |  1999.00 |               2 |
|        10 | Urban Trends    | Backpack                |  1299.00 |               3 |
|        11 | Digital Store   | LED Projector           | 12999.00 |               1 |
|        11 | Digital Store   | Sony Headphones         |  3499.00 |               2 |
|        11 | Digital Store   | Webcam                  |  1999.00 |               3 |
|        12 | Comfort Living  | Sofa Set                | 24999.00 |               1 |
|        12 | Comfort Living  | Wooden Dining Table     | 14999.00 |               2 |
|        12 | Comfort Living  | Bedsheet Set            |  1299.00 |               3 |
|        13 | FitLife Store   | Football Shoes          |  2499.00 |               1 |
|        13 | FitLife Store   | Resistance Bands        |   599.00 |               2 |
|        14 | Smart Shopping  | Sunscreen SPF 50        |   499.00 |               1 |
|        14 | Smart Shopping  | Face Wash               |   299.00 |               2 |
|        15 | Elite Products  | Water Bottle            |   499.00 |               1 |
+-----------+-----------------+-------------------------+----------+-----------------+
42 rows in set (0.12 sec)

--Q38. Assign a row number to every order placed by each customer, ordered by order date.
Query:
mysql> select customer_id,order_id,order_date,
    -> row_number() over(partition by customer_id order by order_date) as order_number
    -> from orders
    -> order by customer_id,order_date;
+-------------+----------+---------------------+--------------+
| customer_id | order_id | order_date          | order_number |
+-------------+----------+---------------------+--------------+
|           1 |       53 | 2026-02-22 10:40:00 |            1 |
|           1 |       71 | 2026-07-28 15:00:00 |            2 |
|           1 |       10 | 2026-11-22 17:50:00 |            3 |
|           2 |       80 | 2026-01-19 19:00:00 |            1 |
|           2 |       40 | 2026-01-26 14:00:00 |            2 |
|           2 |       16 | 2026-06-13 17:30:00 |            3 |
|           3 |       73 | 2025-08-07 17:50:00 |            1 |
|           5 |       47 | 2026-03-31 09:50:00 |            1 |
|           5 |        6 | 2026-04-15 11:00:00 |            2 |
|           5 |       86 | 2026-11-13 10:30:00 |            3 |
|           6 |        1 | 2025-12-21 14:20:00 |            1 |
|           6 |       54 | 2026-10-05 14:10:00 |            2 |
|           7 |       39 | 2026-05-21 15:20:00 |            1 |
|           7 |       91 | 2026-08-27 13:30:00 |            2 |
|           8 |       17 | 2025-12-27 13:50:00 |            1 |
|           8 |       28 | 2026-09-13 17:10:00 |            2 |
|           8 |       57 | 2026-10-05 15:20:00 |            3 |
|           9 |       62 | 2025-09-03 10:40:00 |            1 |
|           9 |       51 | 2026-10-05 14:00:00 |            2 |
|           9 |       20 | 2026-11-16 17:20:00 |            3 |
|          10 |       93 | 2025-08-25 19:20:00 |            1 |
|          10 |       77 | 2026-09-09 13:10:00 |            2 |
|          12 |       22 | 2026-01-23 15:50:00 |            1 |
|          12 |       37 | 2026-08-12 10:30:00 |            2 |
|          13 |       67 | 2025-12-28 19:50:00 |            1 |
|          13 |       30 | 2026-01-11 17:40:00 |            2 |
|          13 |       55 | 2026-04-07 18:20:00 |            3 |
|          14 |       11 | 2025-09-27 11:00:00 |            1 |
|          14 |       35 | 2025-12-18 10:50:00 |            2 |
|          14 |       13 | 2026-06-01 09:10:00 |            3 |
|          15 |       69 | 2025-07-28 10:30:00 |            1 |
|          15 |       97 | 2025-10-28 17:20:00 |            2 |
|          15 |       61 | 2025-11-11 16:00:00 |            3 |
|          16 |        7 | 2025-09-15 10:00:00 |            1 |
|          16 |       78 | 2026-03-17 17:30:00 |            2 |
|          17 |       70 | 2026-05-18 15:50:00 |            1 |
|          17 |       36 | 2026-09-11 13:20:00 |            2 |
|          19 |       74 | 2025-07-06 18:50:00 |            1 |
|          19 |       90 | 2025-10-31 12:50:00 |            2 |
|          19 |       23 | 2026-09-18 11:40:00 |            3 |
|          20 |       38 | 2025-10-16 13:40:00 |            1 |
|          20 |        8 | 2026-01-11 16:50:00 |            2 |
|          20 |       33 | 2026-01-24 15:00:00 |            3 |
|          20 |        4 | 2026-02-06 16:50:00 |            4 |
|          21 |       64 | 2025-09-06 11:30:00 |            1 |
|          21 |       14 | 2026-06-16 15:00:00 |            2 |
|          21 |       42 | 2026-07-19 14:00:00 |            3 |
|          21 |       32 | 2026-07-22 16:10:00 |            4 |
|          22 |        9 | 2025-07-10 18:00:00 |            1 |
|          22 |       25 | 2026-01-14 19:10:00 |            2 |
|          23 |       56 | 2025-10-12 09:20:00 |            1 |
|          23 |       44 | 2026-08-26 11:30:00 |            2 |
|          23 |       59 | 2026-11-25 17:30:00 |            3 |
|          24 |       84 | 2026-02-03 18:10:00 |            1 |
|          24 |       94 | 2026-09-16 17:20:00 |            2 |
|          25 |      100 | 2026-05-13 11:40:00 |            1 |
|          27 |       15 | 2025-12-15 17:20:00 |            1 |
|          27 |       81 | 2026-10-24 18:30:00 |            2 |
|          28 |       63 | 2026-06-06 09:40:00 |            1 |
|          28 |       18 | 2026-08-09 15:10:00 |            2 |
|          28 |       27 | 2026-09-24 12:30:00 |            3 |
|          29 |       19 | 2025-10-08 19:20:00 |            1 |
|          29 |       26 | 2025-12-02 18:00:00 |            2 |
|          30 |       34 | 2025-07-24 19:40:00 |            1 |
|          30 |       72 | 2025-12-13 12:30:00 |            2 |
|          30 |       82 | 2026-10-02 15:50:00 |            3 |
|          31 |       46 | 2026-06-18 14:20:00 |            1 |
|          31 |        5 | 2026-08-10 09:30:00 |            2 |
|          32 |       88 | 2026-04-17 15:10:00 |            1 |
|          34 |       24 | 2026-02-01 11:50:00 |            1 |
|          34 |       68 | 2026-03-12 15:10:00 |            2 |
|          34 |       58 | 2026-03-21 12:40:00 |            3 |
|          34 |       92 | 2026-09-19 10:10:00 |            4 |
|          35 |       83 | 2026-11-30 14:50:00 |            1 |
|          36 |       89 | 2025-10-21 12:30:00 |            1 |
|          36 |       12 | 2026-03-10 17:00:00 |            2 |
|          36 |       79 | 2026-09-08 17:50:00 |            3 |
|          37 |       66 | 2026-04-13 09:00:00 |            1 |
|          37 |       87 | 2026-05-07 15:10:00 |            2 |
|          37 |       50 | 2026-11-22 10:00:00 |            3 |
|          38 |       98 | 2025-10-01 18:10:00 |            1 |
|          38 |       76 | 2025-10-02 12:30:00 |            2 |
|          38 |       85 | 2026-03-18 11:40:00 |            3 |
|          38 |       75 | 2026-08-26 11:40:00 |            4 |
|          40 |       65 | 2025-12-23 16:10:00 |            1 |
|          40 |       48 | 2026-08-06 12:00:00 |            2 |
|          41 |       41 | 2025-10-06 14:00:00 |            1 |
|          41 |       60 | 2026-04-22 13:40:00 |            2 |
|          42 |       99 | 2025-07-20 13:50:00 |            1 |
|          42 |       96 | 2025-09-10 15:00:00 |            2 |
|          42 |       29 | 2026-02-18 09:40:00 |            3 |
|          42 |       45 | 2026-07-13 13:20:00 |            4 |
|          43 |        2 | 2026-09-18 10:10:00 |            1 |
|          45 |       49 | 2025-08-12 13:30:00 |            1 |
|          45 |       95 | 2025-08-21 09:30:00 |            2 |
|          46 |       43 | 2026-04-14 13:40:00 |            1 |
|          46 |       52 | 2026-11-11 15:20:00 |            2 |
|          49 |        3 | 2026-01-11 10:30:00 |            1 |
|          49 |       31 | 2026-01-20 18:50:00 |            2 |
|          49 |       21 | 2026-02-13 12:20:00 |            3 |
+-------------+----------+---------------------+--------------+
100 rows in set (0.05 sec)

--Q39. Calculate the running total of revenue based on order dates.
Query:
mysql> select order_id,order_date,
    -> sum(total_amount) over(order by order_date) as running_total
    -> from orders;
+----------+---------------------+---------------+
| order_id | order_date          | running_total |
+----------+---------------------+---------------+
|       74 | 2025-07-06 18:50:00 |       6998.00 |
|        9 | 2025-07-10 18:00:00 |       9997.00 |
|       99 | 2025-07-20 13:50:00 |      12796.00 |
|       34 | 2025-07-24 19:40:00 |      15795.00 |
|       69 | 2025-07-28 10:30:00 |      16594.00 |
|       73 | 2025-08-07 17:50:00 |      24491.00 |
|       49 | 2025-08-12 13:30:00 |      26290.00 |
|       95 | 2025-08-21 09:30:00 |      27787.00 |
|       93 | 2025-08-25 19:20:00 |      28286.00 |
|       62 | 2025-09-03 10:40:00 |      31785.00 |
|       64 | 2025-09-06 11:30:00 |      33684.00 |
|       96 | 2025-09-10 15:00:00 |      37183.00 |
|        7 | 2025-09-15 10:00:00 |      39181.00 |
|       11 | 2025-09-27 11:00:00 |      43678.00 |
|       98 | 2025-10-01 18:10:00 |      51476.00 |
|       76 | 2025-10-02 12:30:00 |      53975.00 |
|       41 | 2025-10-06 14:00:00 |      56372.00 |
|       19 | 2025-10-08 19:20:00 |      58270.00 |
|       56 | 2025-10-12 09:20:00 |      59668.00 |
|       38 | 2025-10-16 13:40:00 |      70265.00 |
|       89 | 2025-10-21 12:30:00 |      77762.00 |
|       97 | 2025-10-28 17:20:00 |      86260.00 |
|       90 | 2025-10-31 12:50:00 |      86959.00 |
|       61 | 2025-11-11 16:00:00 |      89557.00 |
|       26 | 2025-12-02 18:00:00 |     116455.00 |
|       72 | 2025-12-13 12:30:00 |     118654.00 |
|       15 | 2025-12-15 17:20:00 |     128251.00 |
|       35 | 2025-12-18 10:50:00 |     129050.00 |
|        1 | 2025-12-21 14:20:00 |     129848.00 |
|       65 | 2025-12-23 16:10:00 |     134347.00 |
|       17 | 2025-12-27 13:50:00 |     134746.00 |
|       67 | 2025-12-28 19:50:00 |     136645.00 |
|        3 | 2026-01-11 10:30:00 |     139144.00 |
|        8 | 2026-01-11 16:50:00 |     141043.00 |
|       30 | 2026-01-11 17:40:00 |     141442.00 |
|       25 | 2026-01-14 19:10:00 |     147441.00 |
|       80 | 2026-01-19 19:00:00 |     150338.00 |
|       31 | 2026-01-20 18:50:00 |     151337.00 |
|       22 | 2026-01-23 15:50:00 |     152535.00 |
|       33 | 2026-01-24 15:00:00 |     182533.00 |
|       40 | 2026-01-26 14:00:00 |     184131.00 |
|       24 | 2026-02-01 11:50:00 |     188128.00 |
|       84 | 2026-02-03 18:10:00 |     190126.00 |
|        4 | 2026-02-06 16:50:00 |     192125.00 |
|       21 | 2026-02-13 12:20:00 |     194924.00 |
|       29 | 2026-02-18 09:40:00 |     195623.00 |
|       53 | 2026-02-22 10:40:00 |     197921.00 |
|       12 | 2026-03-10 17:00:00 |     203419.00 |
|       68 | 2026-03-12 15:10:00 |     204918.00 |
|       78 | 2026-03-17 17:30:00 |     206417.00 |
|       85 | 2026-03-18 11:40:00 |     209416.00 |
|       58 | 2026-03-21 12:40:00 |     210115.00 |
|       47 | 2026-03-31 09:50:00 |     214712.00 |
|       55 | 2026-04-07 18:20:00 |     220310.00 |
|       66 | 2026-04-13 09:00:00 |     228107.00 |
|       43 | 2026-04-14 13:40:00 |     233705.00 |
|        6 | 2026-04-15 11:00:00 |     246502.00 |
|       88 | 2026-04-17 15:10:00 |     247401.00 |
|       60 | 2026-04-22 13:40:00 |     248200.00 |
|       87 | 2026-05-07 15:10:00 |     273199.00 |
|      100 | 2026-05-13 11:40:00 |     282198.00 |
|       70 | 2026-05-18 15:50:00 |     292695.00 |
|       39 | 2026-05-21 15:20:00 |     293394.00 |
|       13 | 2026-06-01 09:10:00 |     302393.00 |
|       63 | 2026-06-06 09:40:00 |     304391.00 |
|       16 | 2026-06-13 17:30:00 |     306188.00 |
|       14 | 2026-06-16 15:00:00 |     307487.00 |
|       46 | 2026-06-18 14:20:00 |     316486.00 |
|       45 | 2026-07-13 13:20:00 |     317385.00 |
|       42 | 2026-07-19 14:00:00 |     318384.00 |
|       32 | 2026-07-22 16:10:00 |     320782.00 |
|       71 | 2026-07-28 15:00:00 |     329179.00 |
|       48 | 2026-08-06 12:00:00 |     332176.00 |
|       18 | 2026-08-09 15:10:00 |     333075.00 |
|        5 | 2026-08-10 09:30:00 |     336074.00 |
|       37 | 2026-08-12 10:30:00 |     336973.00 |
|       44 | 2026-08-26 11:30:00 |     338972.00 |
|       75 | 2026-08-26 11:40:00 |     339471.00 |
|       91 | 2026-08-27 13:30:00 |     348470.00 |
|       79 | 2026-09-08 17:50:00 |     353168.00 |
|       77 | 2026-09-09 13:10:00 |     358766.00 |
|       36 | 2026-09-11 13:20:00 |     365264.00 |
|       28 | 2026-09-13 17:10:00 |     369662.00 |
|       94 | 2026-09-16 17:20:00 |     373160.00 |
|        2 | 2026-09-18 10:10:00 |     374659.00 |
|       23 | 2026-09-18 11:40:00 |     375958.00 |
|       92 | 2026-09-19 10:10:00 |     387955.00 |
|       27 | 2026-09-24 12:30:00 |     392353.00 |
|       82 | 2026-10-02 15:50:00 |     396650.00 |
|       51 | 2026-10-05 14:00:00 |     399147.00 |
|       54 | 2026-10-05 14:10:00 |     400745.00 |
|       57 | 2026-10-05 15:20:00 |     430743.00 |
|       81 | 2026-10-24 18:30:00 |     432042.00 |
|       52 | 2026-11-11 15:20:00 |     439040.00 |
|       86 | 2026-11-13 10:30:00 |     441539.00 |
|       20 | 2026-11-16 17:20:00 |     443038.00 |
|       50 | 2026-11-22 10:00:00 |     446537.00 |
|       10 | 2026-11-22 17:50:00 |     447836.00 |
|       59 | 2026-11-25 17:30:00 |     450434.00 |
|       83 | 2026-11-30 14:50:00 |     451933.00 |
+----------+---------------------+---------------+
100 rows in set (0.14 sec)

--Q40. Find the difference between each customer's current order amount and their previous order amount.
Query:
mysql> select customer_id,order_id,order_date,total_amount as current_order_amount,
    -> lag(total_amount) over(partition by customer_id order by order_date,order_id)
    -> as previous_order_amount,
    -> total_amount - lag(total_amount) over(partition by customer_id order by order_date,order_id)
    -> as amount_difference
    -> from orders
    -> order by customer_id,order_date,order_id;
+-------------+----------+---------------------+----------------------+-----------------------+-------------------+
| customer_id | order_id | order_date          | current_order_amount | previous_order_amount | amount_difference |
+-------------+----------+---------------------+----------------------+-----------------------+-------------------+
|           1 |       53 | 2026-02-22 10:40:00 |              2298.00 |                  NULL |              NULL |
|           1 |       71 | 2026-07-28 15:00:00 |              8397.00 |               2298.00 |           6099.00 |
|           1 |       10 | 2026-11-22 17:50:00 |              1299.00 |               8397.00 |          -7098.00 |
|           2 |       80 | 2026-01-19 19:00:00 |              2897.00 |                  NULL |              NULL |
|           2 |       40 | 2026-01-26 14:00:00 |              1598.00 |               2897.00 |          -1299.00 |
|           2 |       16 | 2026-06-13 17:30:00 |              1797.00 |               1598.00 |            199.00 |
|           3 |       73 | 2025-08-07 17:50:00 |              7897.00 |                  NULL |              NULL |
|           5 |       47 | 2026-03-31 09:50:00 |              4597.00 |                  NULL |              NULL |
|           5 |        6 | 2026-04-15 11:00:00 |             12797.00 |               4597.00 |           8200.00 |
|           5 |       86 | 2026-11-13 10:30:00 |              2499.00 |              12797.00 |         -10298.00 |
|           6 |        1 | 2025-12-21 14:20:00 |               798.00 |                  NULL |              NULL |
|           6 |       54 | 2026-10-05 14:10:00 |              1598.00 |                798.00 |            800.00 |
|           7 |       39 | 2026-05-21 15:20:00 |               699.00 |                  NULL |              NULL |
|           7 |       91 | 2026-08-27 13:30:00 |              8999.00 |                699.00 |           8300.00 |
|           8 |       17 | 2025-12-27 13:50:00 |               399.00 |                  NULL |              NULL |
|           8 |       28 | 2026-09-13 17:10:00 |              4398.00 |                399.00 |           3999.00 |
|           8 |       57 | 2026-10-05 15:20:00 |             29998.00 |               4398.00 |          25600.00 |
|           9 |       62 | 2025-09-03 10:40:00 |              3499.00 |                  NULL |              NULL |
|           9 |       51 | 2026-10-05 14:00:00 |              2497.00 |               3499.00 |          -1002.00 |
|           9 |       20 | 2026-11-16 17:20:00 |              1499.00 |               2497.00 |           -998.00 |
|          10 |       93 | 2025-08-25 19:20:00 |               499.00 |                  NULL |              NULL |
|          10 |       77 | 2026-09-09 13:10:00 |              5598.00 |                499.00 |           5099.00 |
|          12 |       22 | 2026-01-23 15:50:00 |              1198.00 |                  NULL |              NULL |
|          12 |       37 | 2026-08-12 10:30:00 |               899.00 |               1198.00 |           -299.00 |
|          13 |       67 | 2025-12-28 19:50:00 |              1899.00 |                  NULL |              NULL |
|          13 |       30 | 2026-01-11 17:40:00 |               399.00 |               1899.00 |          -1500.00 |
|          13 |       55 | 2026-04-07 18:20:00 |              5598.00 |                399.00 |           5199.00 |
|          14 |       11 | 2025-09-27 11:00:00 |              4497.00 |                  NULL |              NULL |
|          14 |       35 | 2025-12-18 10:50:00 |               799.00 |               4497.00 |          -3698.00 |
|          14 |       13 | 2026-06-01 09:10:00 |              8999.00 |                799.00 |           8200.00 |
|          15 |       69 | 2025-07-28 10:30:00 |               799.00 |                  NULL |              NULL |
|          15 |       97 | 2025-10-28 17:20:00 |              8498.00 |                799.00 |           7699.00 |
|          15 |       61 | 2025-11-11 16:00:00 |              2598.00 |               8498.00 |          -5900.00 |
|          16 |        7 | 2025-09-15 10:00:00 |              1998.00 |                  NULL |              NULL |
|          16 |       78 | 2026-03-17 17:30:00 |              1499.00 |               1998.00 |           -499.00 |
|          17 |       70 | 2026-05-18 15:50:00 |             10497.00 |                  NULL |              NULL |
|          17 |       36 | 2026-09-11 13:20:00 |              6498.00 |              10497.00 |          -3999.00 |
|          19 |       74 | 2025-07-06 18:50:00 |              6998.00 |                  NULL |              NULL |
|          19 |       90 | 2025-10-31 12:50:00 |               699.00 |               6998.00 |          -6299.00 |
|          19 |       23 | 2026-09-18 11:40:00 |              1299.00 |                699.00 |            600.00 |
|          20 |       38 | 2025-10-16 13:40:00 |             10597.00 |                  NULL |              NULL |
|          20 |        8 | 2026-01-11 16:50:00 |              1899.00 |              10597.00 |          -8698.00 |
|          20 |       33 | 2026-01-24 15:00:00 |             29998.00 |               1899.00 |          28099.00 |
|          20 |        4 | 2026-02-06 16:50:00 |              1999.00 |              29998.00 |         -27999.00 |
|          21 |       64 | 2025-09-06 11:30:00 |              1899.00 |                  NULL |              NULL |
|          21 |       14 | 2026-06-16 15:00:00 |              1299.00 |               1899.00 |           -600.00 |
|          21 |       42 | 2026-07-19 14:00:00 |               999.00 |               1299.00 |           -300.00 |
|          21 |       32 | 2026-07-22 16:10:00 |              2398.00 |                999.00 |           1399.00 |
|          22 |        9 | 2025-07-10 18:00:00 |              2999.00 |                  NULL |              NULL |
|          22 |       25 | 2026-01-14 19:10:00 |              5999.00 |               2999.00 |           3000.00 |
|          23 |       56 | 2025-10-12 09:20:00 |              1398.00 |                  NULL |              NULL |
|          23 |       44 | 2026-08-26 11:30:00 |              1999.00 |               1398.00 |            601.00 |
|          23 |       59 | 2026-11-25 17:30:00 |              2598.00 |               1999.00 |            599.00 |
|          24 |       84 | 2026-02-03 18:10:00 |              1998.00 |                  NULL |              NULL |
|          24 |       94 | 2026-09-16 17:20:00 |              3498.00 |               1998.00 |           1500.00 |
|          25 |      100 | 2026-05-13 11:40:00 |              8999.00 |                  NULL |              NULL |
|          27 |       15 | 2025-12-15 17:20:00 |              9597.00 |                  NULL |              NULL |
|          27 |       81 | 2026-10-24 18:30:00 |              1299.00 |               9597.00 |          -8298.00 |
|          28 |       63 | 2026-06-06 09:40:00 |              1998.00 |                  NULL |              NULL |
|          28 |       18 | 2026-08-09 15:10:00 |               899.00 |               1998.00 |          -1099.00 |
|          28 |       27 | 2026-09-24 12:30:00 |              4398.00 |                899.00 |           3499.00 |
|          29 |       19 | 2025-10-08 19:20:00 |              1898.00 |                  NULL |              NULL |
|          29 |       26 | 2025-12-02 18:00:00 |             26898.00 |               1898.00 |          25000.00 |
|          30 |       34 | 2025-07-24 19:40:00 |              2999.00 |                  NULL |              NULL |
|          30 |       72 | 2025-12-13 12:30:00 |              2199.00 |               2999.00 |           -800.00 |
|          30 |       82 | 2026-10-02 15:50:00 |              4297.00 |               2199.00 |           2098.00 |
|          31 |       46 | 2026-06-18 14:20:00 |              8999.00 |                  NULL |              NULL |
|          31 |        5 | 2026-08-10 09:30:00 |              2999.00 |               8999.00 |          -6000.00 |
|          32 |       88 | 2026-04-17 15:10:00 |               899.00 |                  NULL |              NULL |
|          34 |       24 | 2026-02-01 11:50:00 |              3997.00 |                  NULL |              NULL |
|          34 |       68 | 2026-03-12 15:10:00 |              1499.00 |               3997.00 |          -2498.00 |
|          34 |       58 | 2026-03-21 12:40:00 |               699.00 |               1499.00 |           -800.00 |
|          34 |       92 | 2026-09-19 10:10:00 |             11997.00 |                699.00 |          11298.00 |
|          35 |       83 | 2026-11-30 14:50:00 |              1499.00 |                  NULL |              NULL |
|          36 |       89 | 2025-10-21 12:30:00 |              7497.00 |                  NULL |              NULL |
|          36 |       12 | 2026-03-10 17:00:00 |              5498.00 |               7497.00 |          -1999.00 |
|          36 |       79 | 2026-09-08 17:50:00 |              4698.00 |               5498.00 |           -800.00 |
|          37 |       66 | 2026-04-13 09:00:00 |              7797.00 |                  NULL |              NULL |
|          37 |       87 | 2026-05-07 15:10:00 |             24999.00 |               7797.00 |          17202.00 |
|          37 |       50 | 2026-11-22 10:00:00 |              3499.00 |              24999.00 |         -21500.00 |
|          38 |       98 | 2025-10-01 18:10:00 |              7798.00 |                  NULL |              NULL |
|          38 |       76 | 2025-10-02 12:30:00 |              2499.00 |               7798.00 |          -5299.00 |
|          38 |       85 | 2026-03-18 11:40:00 |              2999.00 |               2499.00 |            500.00 |
|          38 |       75 | 2026-08-26 11:40:00 |               499.00 |               2999.00 |          -2500.00 |
|          40 |       65 | 2025-12-23 16:10:00 |              4499.00 |                  NULL |              NULL |
|          40 |       48 | 2026-08-06 12:00:00 |              2997.00 |               4499.00 |          -1502.00 |
|          41 |       41 | 2025-10-06 14:00:00 |              2397.00 |                  NULL |              NULL |
|          41 |       60 | 2026-04-22 13:40:00 |               799.00 |               2397.00 |          -1598.00 |
|          42 |       99 | 2025-07-20 13:50:00 |              2799.00 |                  NULL |              NULL |
|          42 |       96 | 2025-09-10 15:00:00 |              3499.00 |               2799.00 |            700.00 |
|          42 |       29 | 2026-02-18 09:40:00 |               699.00 |               3499.00 |          -2800.00 |
|          42 |       45 | 2026-07-13 13:20:00 |               899.00 |                699.00 |            200.00 |
|          43 |        2 | 2026-09-18 10:10:00 |              1499.00 |                  NULL |              NULL |
|          45 |       49 | 2025-08-12 13:30:00 |              1799.00 |                  NULL |              NULL |
|          45 |       95 | 2025-08-21 09:30:00 |              1497.00 |               1799.00 |           -302.00 |
|          46 |       43 | 2026-04-14 13:40:00 |              5598.00 |                  NULL |              NULL |
|          46 |       52 | 2026-11-11 15:20:00 |              6998.00 |               5598.00 |           1400.00 |
|          49 |        3 | 2026-01-11 10:30:00 |              2499.00 |                  NULL |              NULL |
|          49 |       31 | 2026-01-20 18:50:00 |               999.00 |               2499.00 |          -1500.00 |
|          49 |       21 | 2026-02-13 12:20:00 |              2799.00 |                999.00 |           1800.00 |
+-------------+----------+---------------------+----------------------+-----------------------+-------------------+
100 rows in set (0.17 sec)

--Q41. Find the first order and latest order of every customer.
Query:
mysql> select distinct orders.customer_id,customer_name,
    -> min(order_date) over(partition by orders.customer_id)
    -> as first_order_date,
    -> max(order_date) over(partition by orders.customer_id)
    -> as latest_order_date
    -> from customers inner join orders on
    -> customers.customer_id = orders.customer_id
    -> order by orders.customer_id;
+-------------+------------------+---------------------+---------------------+
| customer_id | customer_name    | first_order_date    | latest_order_date   |
+-------------+------------------+---------------------+---------------------+
|           1 | Akash More       | 2026-02-22 10:40:00 | 2026-11-22 17:50:00 |
|           2 | Riya Deshmukh    | 2026-01-19 19:00:00 | 2026-06-13 17:30:00 |
|           3 | Varun Malhotra   | 2025-08-07 17:50:00 | 2025-08-07 17:50:00 |
|           5 | Nikhil Pawar     | 2026-03-31 09:50:00 | 2026-11-13 10:30:00 |
|           6 | Simran Kaur      | 2025-12-21 14:20:00 | 2026-10-05 14:10:00 |
|           7 | Dev Patel        | 2026-05-21 15:20:00 | 2026-08-27 13:30:00 |
|           8 | Tanvi Sinha      | 2025-12-27 13:50:00 | 2026-10-05 15:20:00 |
|           9 | Manish Yadav     | 2025-09-03 10:40:00 | 2026-11-16 17:20:00 |
|          10 | Aarohi Mishra    | 2025-08-25 19:20:00 | 2026-09-09 13:10:00 |
|          12 | Nisha Menon      | 2026-01-23 15:50:00 | 2026-08-12 10:30:00 |
|          13 | Yash Thakur      | 2025-12-28 19:50:00 | 2026-04-07 18:20:00 |
|          14 | Diya Banerjee    | 2025-09-27 11:00:00 | 2026-06-01 09:10:00 |
|          15 | Harsh Jain       | 2025-07-28 10:30:00 | 2025-11-11 16:00:00 |
|          16 | Mansi Chavan     | 2025-09-15 10:00:00 | 2026-03-17 17:30:00 |
|          17 | Pranav Shetty    | 2026-05-18 15:50:00 | 2026-09-11 13:20:00 |
|          19 | Ritesh Soni      | 2025-07-06 18:50:00 | 2026-09-18 11:40:00 |
|          20 | Sakshi Reddy     | 2025-10-16 13:40:00 | 2026-02-06 16:50:00 |
|          21 | Omkar Jadhav     | 2025-09-06 11:30:00 | 2026-07-22 16:10:00 |
|          22 | Pallavi Nair     | 2025-07-10 18:00:00 | 2026-01-14 19:10:00 |
|          23 | Kunal Arora      | 2025-10-12 09:20:00 | 2026-11-25 17:30:00 |
|          24 | Shreya Mukherjee | 2026-02-03 18:10:00 | 2026-09-16 17:20:00 |
|          25 | Abhishek Das     | 2026-05-13 11:40:00 | 2026-05-13 11:40:00 |
|          27 | Saurabh Tiwari   | 2025-12-15 17:20:00 | 2026-10-24 18:30:00 |
|          28 | Kritika Bose     | 2026-06-06 09:40:00 | 2026-09-24 12:30:00 |
|          29 | Mohit Bansal     | 2025-10-08 19:20:00 | 2025-12-02 18:00:00 |
|          30 | Ayesha Khan      | 2025-07-24 19:40:00 | 2026-10-02 15:50:00 |
|          31 | Gaurav Kulkarni  | 2026-06-18 14:20:00 | 2026-08-10 09:30:00 |
|          32 | Ritika Sharma    | 2026-04-17 15:10:00 | 2026-04-17 15:10:00 |
|          34 | Ananya Bose      | 2026-02-01 11:50:00 | 2026-09-19 10:10:00 |
|          35 | Sanket Patil     | 2026-11-30 14:50:00 | 2026-11-30 14:50:00 |
|          36 | Rahul Verma      | 2025-10-21 12:30:00 | 2026-09-08 17:50:00 |
|          37 | Neha Joshi       | 2026-04-13 09:00:00 | 2026-11-22 10:00:00 |
|          38 | Aman Gupta       | 2025-10-01 18:10:00 | 2026-08-26 11:40:00 |
|          40 | Vikram Singh     | 2025-12-23 16:10:00 | 2026-08-06 12:00:00 |
|          41 | Sneha Kulkarni   | 2025-10-06 14:00:00 | 2026-04-22 13:40:00 |
|          42 | Arjun Mehta      | 2025-07-20 13:50:00 | 2026-07-13 13:20:00 |
|          43 | Kavya Iyer       | 2026-09-18 10:10:00 | 2026-09-18 10:10:00 |
|          45 | Meera Shah       | 2025-08-12 13:30:00 | 2025-08-21 09:30:00 |
|          46 | Aditya Rao       | 2026-04-14 13:40:00 | 2026-11-11 15:20:00 |
|          49 | Anjali Das       | 2026-01-11 10:30:00 | 2026-02-13 12:20:00 |
+-------------+------------------+---------------------+---------------------+
40 rows in set (0.33 sec)

--Q42. Calculate each product's percentage contribution to its seller's total revenue.
Query:
mysql> with product_revenue as (
    ->  select sellers.seller_id,seller_name,products.product_id,product_name,sum(subtotal) AS product_total_revenue
    ->  from sellers left join products
    ->  on sellers.seller_id = products.seller_id
    ->  left join order_items on products.product_id = order_items.product_id
    ->  group by sellers.seller_id,seller_name,products.product_id, product_name)
    ->  select seller_id,seller_name,product_id,product_name,product_total_revenue as product_total_revenue,
    ->  sum(product_total_revenue) over (partition by seller_id) as seller_total_revenue,
    ->  round((product_total_revenue * 100.0) /sum(product_total_revenue) over (partition by seller_id),2) as product_contribution_percentage
    ->  from product_revenue order by seller_id, product_contribution_percentage desc;
+-----------+-----------------+------------+-------------------------+-----------------------+----------------------+---------------------------------+
| seller_id | seller_name     | product_id | product_name            | product_total_revenue | seller_total_revenue | product_contribution_percentage |
+-----------+-----------------+------------+-------------------------+-----------------------+----------------------+---------------------------------+
|         1 | Tech World      |          4 | Samsung Monitor         |              53994.00 |             62188.00 |                           86.82 |
|         1 | Tech World      |          3 | Mechanical Keyboard     |               4998.00 |             62188.00 |                            8.04 |
|         1 | Tech World      |          2 | HP Wireless Mouse       |               3196.00 |             62188.00 |                            5.14 |
|         1 | Tech World      |          1 | Dell Inspiron Laptop    |                  NULL |             62188.00 |                            NULL |
|         2 | Fashion Hub     |          5 | Men Casual Shirt        |               7992.00 |             21184.00 |                           37.73 |
|         2 | Fashion Hub     |          7 | Men Jeans               |               7495.00 |             21184.00 |                           35.38 |
|         2 | Fashion Hub     |          8 | Women Summer Dress      |               5697.00 |             21184.00 |                           26.89 |
|         2 | Fashion Hub     |          6 | Women Kurti             |                  NULL |             21184.00 |                            NULL |
|         3 | Home Essentials |          9 | Office Chair            |              29995.00 |             70178.00 |                           42.74 |
|         3 | Home Essentials |         10 | Study Table             |              22495.00 |             70178.00 |                           32.05 |
|         3 | Home Essentials |         11 | Bookshelf               |              10497.00 |             70178.00 |                           14.96 |
|         3 | Home Essentials |         12 | Wall Clock              |               7191.00 |             70178.00 |                           10.25 |
|         4 | Gadget Zone     |         15 | Bluetooth Speaker       |               7196.00 |             18489.00 |                           38.92 |
|         4 | Gadget Zone     |         13 | Boat Airdopes 141       |               6495.00 |             18489.00 |                           35.13 |
|         4 | Gadget Zone     |         14 | Smart Watch             |               2999.00 |             18489.00 |                           16.22 |
|         4 | Gadget Zone     |         16 | Power Bank              |               1799.00 |             18489.00 |                            9.73 |
|         5 | Style Avenue    |         19 | Sports Jacket           |              13194.00 |             18582.00 |                           71.00 |
|         5 | Style Avenue    |         18 | Cotton T-Shirt          |               2994.00 |             18582.00 |                           16.11 |
|         5 | Style Avenue    |         20 | Shampoo                 |               2394.00 |             18582.00 |                           12.88 |
|         5 | Style Avenue    |         17 | Women Saree             |                  NULL |             18582.00 |                            NULL |
|         6 | Sports Central  |         21 | Cricket Bat             |              14994.00 |             23087.00 |                           64.95 |
|         6 | Sports Central  |         24 | Dumbbell Set            |               3998.00 |             23087.00 |                           17.32 |
|         6 | Sports Central  |         22 | Football                |               2697.00 |             23087.00 |                           11.68 |
|         6 | Sports Central  |         23 | Yoga Mat                |               1398.00 |             23087.00 |                            6.06 |
|         7 | Book Paradise   |         26 | Data Science Handbook   |               4495.00 |             10885.00 |                           41.30 |
|         7 | Book Paradise   |         28 | Physics Fundamentals    |               3495.00 |             10885.00 |                           32.11 |
|         7 | Book Paradise   |         25 | Python Programming Book |               2396.00 |             10885.00 |                           22.01 |
|         7 | Book Paradise   |         27 | SQL Beginner Guide      |                499.00 |             10885.00 |                            4.58 |
|         8 | Kitchen Kart    |         30 | Mixer Grinder           |              30789.00 |             51374.00 |                           59.93 |
|         8 | Kitchen Kart    |         29 | Pressure Cooker         |               7596.00 |             51374.00 |                           14.79 |
|         8 | Kitchen Kart    |         31 | Electric Kettle         |               6993.00 |             51374.00 |                           13.61 |
|         8 | Kitchen Kart    |         32 | Dinner Set              |               5996.00 |             51374.00 |                           11.67 |
|         9 | Mobile Mart     |         33 | iPhone 15               |                  NULL |                 NULL |                            NULL |
|         9 | Mobile Mart     |         34 | Samsung Galaxy M35      |                  NULL |                 NULL |                            NULL |
|         9 | Mobile Mart     |         35 | Samsung Smart TV        |                  NULL |                 NULL |                            NULL |
|        10 | Urban Trends    |         36 | Running Shoes           |               8997.00 |             19088.00 |                           47.13 |
|        10 | Urban Trends    |         39 | Leather Wallet          |               4794.00 |             19088.00 |                           25.12 |
|        10 | Urban Trends    |         38 | Travel Bag              |               3998.00 |             19088.00 |                           20.95 |
|        10 | Urban Trends    |         37 | Backpack                |               1299.00 |             19088.00 |                            6.81 |
|        11 | Digital Store   |         40 | Sony Headphones         |              38489.00 |             40488.00 |                           95.06 |
|        11 | Digital Store   |         42 | Webcam                  |               1999.00 |             40488.00 |                            4.94 |
|        11 | Digital Store   |         41 | LED Projector           |                  NULL |             40488.00 |                            NULL |
|        12 | Comfort Living  |         44 | Wooden Dining Table     |              59996.00 |            113891.00 |                           52.68 |
|        12 | Comfort Living  |         43 | Sofa Set                |              49998.00 |            113891.00 |                           43.90 |
|        12 | Comfort Living  |         45 | Bedsheet Set            |               3897.00 |            113891.00 |                            3.42 |
|        13 | FitLife Store   |         46 | Football Shoes          |               2499.00 |              2499.00 |                          100.00 |
|        13 | FitLife Store   |         47 | Resistance Bands        |                  NULL |              2499.00 |                            NULL |
|        14 | Smart Shopping  |         48 | Sunscreen SPF 50        |                  NULL |                 NULL |                            NULL |
|        14 | Smart Shopping  |         49 | Face Wash               |                  NULL |                 NULL |                            NULL |
|        15 | Elite Products  |         50 | Water Bottle            |                  NULL |                 NULL |                            NULL |
+-----------+-----------------+------------+-------------------------+-----------------------+----------------------+---------------------------------+
50 rows in set (0.11 sec)

--Q43. Find the highest-revenue-generating product for each seller.
Query:
mysql> with product_revenue as (
    -> select sellers.seller_id,seller_name,products.product_id,product_name,sum(subtotal) as product_total_revenue
    -> from sellers left join products on sellers.seller_id = products.seller_id
    -> left join order_items on products.product_id = order_items.product_id
    -> group by sellers.seller_id,seller_name,products.product_id,product_name),
    -> ranked_products as (
    -> select *,dense_rank() over (partition by seller_id order by product_total_revenue desc) as revenue_rank from product_revenue)
    -> select seller_id,seller_name,product_id,product_name,product_total_revenue from ranked_products where revenue_rank = 1 order by seller_id;
+-----------+-----------------+------------+-----------------------+-----------------------+
| seller_id | seller_name     | product_id | product_name          | product_total_revenue |
+-----------+-----------------+------------+-----------------------+-----------------------+
|         1 | Tech World      |          4 | Samsung Monitor       |              53994.00 |
|         2 | Fashion Hub     |          5 | Men Casual Shirt      |               7992.00 |
|         3 | Home Essentials |          9 | Office Chair          |              29995.00 |
|         4 | Gadget Zone     |         15 | Bluetooth Speaker     |               7196.00 |
|         5 | Style Avenue    |         19 | Sports Jacket         |              13194.00 |
|         6 | Sports Central  |         21 | Cricket Bat           |              14994.00 |
|         7 | Book Paradise   |         26 | Data Science Handbook |               4495.00 |
|         8 | Kitchen Kart    |         30 | Mixer Grinder         |              30789.00 |
|         9 | Mobile Mart     |         33 | iPhone 15             |                  NULL |
|         9 | Mobile Mart     |         34 | Samsung Galaxy M35    |                  NULL |
|         9 | Mobile Mart     |         35 | Samsung Smart TV      |                  NULL |
|        10 | Urban Trends    |         36 | Running Shoes         |               8997.00 |
|        11 | Digital Store   |         40 | Sony Headphones       |              38489.00 |
|        12 | Comfort Living  |         44 | Wooden Dining Table   |              59996.00 |
|        13 | FitLife Store   |         46 | Football Shoes        |               2499.00 |
|        14 | Smart Shopping  |         48 | Sunscreen SPF 50      |                  NULL |
|        14 | Smart Shopping  |         49 | Face Wash             |                  NULL |
|        15 | Elite Products  |         50 | Water Bottle          |                  NULL |
+-----------+-----------------+------------+-----------------------+-----------------------+
18 rows in set (0.04 sec)

--Q44. Classify customers into three groups based on their total spending:
- High Value: Spending above ₹20,000
- Medium Value: Spending between ₹5,000 and ₹20,000
- Low Value: Spending below ₹5,000
Display customer name, total spending and customer segment.
Query:
mysql> with customer_spending as (
    ->  select customers.customer_id,customer_name,sum(total_amount) as total_spending
    ->  from customers inner join orders
    ->  on customers.customer_id = orders.customer_id
    ->  group by customers.customer_id,customer_name)
    ->  select customer_name,total_spending,
    ->  case
    ->  when total_spending > 20000 then 'high value'
    ->  when total_spending between 5000 and 20000 then 'medium value'
    ->  when total_spending < 5000 then 'low value'
    ->  end as customer_segment
    ->  from customer_spending order by total_spending desc;
+------------------+----------------+------------------+
| customer_name    | total_spending | customer_segment |
+------------------+----------------+------------------+
| Sakshi Reddy     |       44493.00 | high value       |
| Neha Joshi       |       36295.00 | high value       |
| Tanvi Sinha      |       34795.00 | high value       |
| Mohit Bansal     |       28796.00 | high value       |
| Nikhil Pawar     |       19893.00 | medium value     |
| Ananya Bose      |       18192.00 | medium value     |
| Rahul Verma      |       17693.00 | medium value     |
| Pranav Shetty    |       16995.00 | medium value     |
| Diya Banerjee    |       14295.00 | medium value     |
| Aman Gupta       |       13795.00 | medium value     |
| Aditya Rao       |       12596.00 | medium value     |
| Gaurav Kulkarni  |       11998.00 | medium value     |
| Akash More       |       11994.00 | medium value     |
| Harsh Jain       |       11895.00 | medium value     |
| Saurabh Tiwari   |       10896.00 | medium value     |
| Dev Patel        |        9698.00 | medium value     |
| Ayesha Khan      |        9495.00 | medium value     |
| Abhishek Das     |        8999.00 | medium value     |
| Pallavi Nair     |        8998.00 | medium value     |
| Ritesh Soni      |        8996.00 | medium value     |
| Varun Malhotra   |        7897.00 | medium value     |
| Arjun Mehta      |        7896.00 | medium value     |
| Yash Thakur      |        7896.00 | medium value     |
| Vikram Singh     |        7496.00 | medium value     |
| Manish Yadav     |        7495.00 | medium value     |
| Kritika Bose     |        7295.00 | medium value     |
| Omkar Jadhav     |        6595.00 | medium value     |
| Anjali Das       |        6297.00 | medium value     |
| Riya Deshmukh    |        6292.00 | medium value     |
| Aarohi Mishra    |        6097.00 | medium value     |
| Kunal Arora      |        5995.00 | medium value     |
| Shreya Mukherjee |        5496.00 | medium value     |
| Mansi Chavan     |        3497.00 | low value        |
| Meera Shah       |        3296.00 | low value        |
| Sneha Kulkarni   |        3196.00 | low value        |
| Simran Kaur      |        2396.00 | low value        |
| Nisha Menon      |        2097.00 | low value        |
| Kavya Iyer       |        1499.00 | low value        |
| Sanket Patil     |        1499.00 | low value        |
| Ritika Sharma    |         899.00 | low value        |
+------------------+----------------+------------------+
40 rows in set (0.01 sec)

--Q45. Calculate monthly revenue and compare it with the previous month's revenue. Display the percentage growth or decline.
Query:
mysql> with monthly_revenue as (
    ->  select year(order_date) as revenue_year,month(order_date) as revenue_month,sum(total_amount) as current_month_revenue
    ->  from orders
    ->  group by year(order_date),month(order_date)),
    ->  revenue_comparison as (
    ->  select revenue_year,revenue_month,current_month_revenue,lag(current_month_revenue) over (order by revenue_year,revenue_month)
    ->  as previous_month_revenue from monthly_revenue)
    -> select revenue_year,revenue_month,current_month_revenue,previous_month_revenue,
    ->  round((current_month_revenue - previous_month_revenue) * 100.0 / nullif(previous_month_revenue, 0),2) as growth_percentage
    ->  from revenue_comparison order by revenue_year, revenue_month;
+--------------+---------------+-----------------------+------------------------+-------------------+
| revenue_year | revenue_month | current_month_revenue | previous_month_revenue | growth_percentage |
+--------------+---------------+-----------------------+------------------------+-------------------+
|         2025 |             7 |              16594.00 |                   NULL |              NULL |
|         2025 |             8 |              11692.00 |               16594.00 |            -29.54 |
|         2025 |             9 |              15392.00 |               11692.00 |             31.65 |
|         2025 |            10 |              43281.00 |               15392.00 |            181.19 |
|         2025 |            11 |               2598.00 |               43281.00 |            -94.00 |
|         2025 |            12 |              47088.00 |                2598.00 |           1712.47 |
|         2026 |             1 |              47486.00 |               47088.00 |              0.85 |
|         2026 |             2 |              13790.00 |               47486.00 |            -70.96 |
|         2026 |             3 |              16791.00 |               13790.00 |             21.76 |
|         2026 |             4 |              33488.00 |               16791.00 |             99.44 |
|         2026 |             5 |              45194.00 |               33488.00 |             34.96 |
|         2026 |             6 |              23092.00 |               45194.00 |            -48.90 |
|         2026 |             7 |              12693.00 |               23092.00 |            -45.03 |
|         2026 |             8 |              19291.00 |               12693.00 |             51.98 |
|         2026 |             9 |              43883.00 |               19291.00 |            127.48 |
|         2026 |            10 |              39689.00 |               43883.00 |             -9.56 |
|         2026 |            11 |              19891.00 |               39689.00 |            -49.88 |
+--------------+---------------+-----------------------+------------------------+-------------------+
17 rows in set (0.02 sec)

--Q46. Find the success rate of payments for each payment method.  
Query:
mysql> select payment_method,count(*) as total_payments,
    -> sum(case when payment_status = 'successful' then 1 else 0 end) as successful_payments,
    -> round(sum(case when payment_status = 'successful' then 1 else 0 end)*100.0/count(*),2) as success_rate_percentage
    -> from payments group by payment_method order by success_rate_percentage desc;
+------------------+----------------+---------------------+-------------------------+
| payment_method   | total_payments | successful_payments | success_rate_percentage |
+------------------+----------------+---------------------+-------------------------+
| Wallet           |             10 |                  10 |                  100.00 |
| Debit Card       |             17 |                  16 |                   94.12 |
| UPI              |             36 |                  33 |                   91.67 |
| Credit Card      |             19 |                  15 |                   78.95 |
| Net Banking      |              9 |                   7 |                   77.78 |
| Cash on Delivery |              9 |                   0 |                    0.00 |
+------------------+----------------+---------------------+-------------------------+
6 rows in set (0.03 sec)

--Q47. Identify products that have generated high revenue but currently have low stock (less than 10 units).
Query:
mysql> with product_revenue as (
    -> select products.product_id,product_name,stock_quantity,sum(subtotal) as total_revenue
    -> from products left join order_items on products.product_id = order_items.product_id
    -> group by products.product_id,product_name,stock_quantity)
    -> select product_id,product_name,stock_quantity,total_revenue
    -> from product_revenue where stock_quantity < 10 and total_revenue > 10000 order by total_revenue desc;
+------------+--------------+----------------+---------------+
| product_id | product_name | stock_quantity | total_revenue |
+------------+--------------+----------------+---------------+
|         43 | Sofa Set     |              8 |      49998.00 |
+------------+--------------+----------------+---------------+
1 row in set (0.00 sec)

--Q48. Find customers who placed orders in at least two different months.
Query:
mysql> select customers.customer_id,customer_name,count(distinct month(order_date)) as total_months
    -> from customers inner join orders on customers.customer_id = orders.customer_id
    -> group by customers.customer_id,customer_name
    -> having count(distinct month(order_date)) >= 2;
+-------------+------------------+--------------+
| customer_id | customer_name    | total_months |
+-------------+------------------+--------------+
|           1 | Akash More       |            3 |
|           2 | Riya Deshmukh    |            2 |
|           5 | Nikhil Pawar     |            3 |
|           6 | Simran Kaur      |            2 |
|           7 | Dev Patel        |            2 |
|           8 | Tanvi Sinha      |            3 |
|           9 | Manish Yadav     |            3 |
|          10 | Aarohi Mishra    |            2 |
|          12 | Nisha Menon      |            2 |
|          13 | Yash Thakur      |            3 |
|          14 | Diya Banerjee    |            3 |
|          15 | Harsh Jain       |            3 |
|          16 | Mansi Chavan     |            2 |
|          17 | Pranav Shetty    |            2 |
|          19 | Ritesh Soni      |            3 |
|          20 | Sakshi Reddy     |            3 |
|          21 | Omkar Jadhav     |            3 |
|          22 | Pallavi Nair     |            2 |
|          23 | Kunal Arora      |            3 |
|          24 | Shreya Mukherjee |            2 |
|          27 | Saurabh Tiwari   |            2 |
|          28 | Kritika Bose     |            3 |
|          29 | Mohit Bansal     |            2 |
|          30 | Ayesha Khan      |            3 |
|          31 | Gaurav Kulkarni  |            2 |
|          34 | Ananya Bose      |            3 |
|          36 | Rahul Verma      |            3 |
|          37 | Neha Joshi       |            3 |
|          38 | Aman Gupta       |            3 |
|          40 | Vikram Singh     |            2 |
|          41 | Sneha Kulkarni   |            2 |
|          42 | Arjun Mehta      |            3 |
|          46 | Aditya Rao       |            2 |
|          49 | Anjali Das       |            2 |
+-------------+------------------+--------------+
34 rows in set (0.01 sec)

--Q49. Rank sellers based on their total revenue and display their rank, seller name and total revenue.
Query:
mysql> with seller_revenue as (
    -> select sellers.seller_id,seller_name,sum(subtotal) as total_revenue
    -> from sellers inner join products on sellers.seller_id = products.seller_id
    -> inner join order_items on products.product_id = order_items.product_id
    -> group by sellers.seller_id, seller_name)
    -> select dense_rank() over (order by total_revenue desc) as seller_rank,seller_name,total_revenue
    -> from seller_revenue order by seller_rank;
+-------------+-----------------+---------------+
| seller_rank | seller_name     | total_revenue |
+-------------+-----------------+---------------+
|           1 | Comfort Living  |     113891.00 |
|           2 | Home Essentials |      70178.00 |
|           3 | Tech World      |      62188.00 |
|           4 | Kitchen Kart    |      51374.00 |
|           5 | Digital Store   |      40488.00 |
|           6 | Sports Central  |      23087.00 |
|           7 | Fashion Hub     |      21184.00 |
|           8 | Urban Trends    |      19088.00 |
|           9 | Style Avenue    |      18582.00 |
|          10 | Gadget Zone     |      18489.00 |
|          11 | Book Paradise   |      10885.00 |
|          12 | FitLife Store   |       2499.00 |
+-------------+-----------------+---------------+
12 rows in set (0.01 sec)

--Q50. Find orders where the sum of individual order-item subtotals does not match the total_amount stored in the orders table.
Query:
mysql> select orders.order_id,orders.total_amount,sum(order_items.subtotal) as calculated_total
    -> from orders inner join order_items on orders.order_id = order_items.order_id
    -> group by orders.order_id,orders.total_amount
    -> having orders.total_amount != sum(order_items.subtotal);
Empty set (0.01 sec)









































