CREATE DATABASE ecommerce;
USE ecommerce;

CREATE TABLE customers(
  id int AUTO_INCREMENT PRIMARY KEY,
  name varchar(15),
  email varchar(30),
  address text
  );
  
 CREATE TABLE orders(
  customer_id int,
   order_id int AUTO_INCREMENT PRIMARY KEY,
   order_date date,
   total_amount int,
   FOREIGN KEY (customer_id)
   REFERENCES customers(id)
   );
   
 CREATE TABLE products(
   product_id int  AUTO_INCREMENT PRIMARY KEY,
   product_name varchar(20),
   product_price int,
   product_description varchar(30)
   );
   
   
   insert  into customers(name, email, address) values
   ("Akhila", "akhila@gmail.com", "Hyderabad"),
   ("Nikhil", "nikhil@gmail.com", "Delhi"),
   ("Vysh", "vysh@gmail.com", "Chennai"),
   ("Manjula", "manjula@gmail.com", "Mumbai"),
   ("Mahender", "mahender@gmail.com", "Pune");
   
   insert into orders(customer_id, order_date, total_amount) values
   (1, '2026-01-28', 150),
   (2, '2025-12-21', 200),
   (3, '2026-02-08', 110),
   (1, '2022-10-18', 260),
   (4, '2026-02-04', 140),
   (3, '2025-11-13', 380),
   (2, '2026-01-11', 200);
   
    INSERT INTO products(product_name, product_price, product_description) values
    ("Product A", 100, "Mouse"),
    ("Product B", 120, "Headset"),
    ("Product C", 140, "Mobile"),
    ("Product D", 110, "Watch");

-- queries
  -- #1 Retrieve all customers who have placed an order in the last 30 days.
  SELECT customers.name 
  FROM customers
  JOIN orders 
  on customers.id= orders.customer_id 
   -- Joining customers with orders using customer_id
  WHERE orders.order_date >= CURDATE() - INTERVAL 30 DAY;
    -- filtering only  orders placed in the last 30 days


 -- #2 Get the total amount of all orders placed by each customer.
 SELECT  customers.name, SUM(orders.total_amount) 
 -- Joining customers with their orders and calculating the total amount 
 -- spent by each customer using SUM
 FROM customers
 JOIN orders
 ON customers.id= orders.customer_id
 GROUP BY customers.name ;
 -- grouping by customer name

 -- 3 update the price of Product C to 45.00
 UPDATE products
SET product_price=45.00

WHERE product_name='Product C'; -- making changes to product C

-- 4 Add a new column discount to the products table.
ALTER TABLE products -- modifying the table
ADD discount int; -- adding new column

-- 5 Retrieve the top 3 products with the highest price.
SELECT product_name, product_price
FROM products
ORDER BY product_price DESC -- sorting products by price in descending order
LIMIT 3; -- limit restricts results to top 3

-- 7 Join the orders and customers tables to retrieve the customer's name and order date for each order.
SELECT customers.name, orders.order_date
FROM customers
JOIN orders
ON customers.id = orders.customer_id;

-- 8 Retrieve the orders with a total amount greater than 150.00
SELECT * FROM orders
WHERE total_amount > 150;

-- 9 Normalize the database by creating a separate table for order items
-- and updating the orders table to reference the order_items table.
CREATE TABLE order_items(
order_id INT,
  product_id INT,
  quantity INT,
  FOREIGN KEY (order_id)
  REFERENCES orders(order_id),
  FOREIGN KEY (product_id)
  REFERENCES products(product_id)
);
INSERT INTO order_items (order_id, product_id, quantity)
VALUES
(1, 1, 2),
(2, 2, 1),
(3, 1, 1),
(4, 3, 2),
(5, 4, 1);

-- Orders now linked to products through order_items table


-- 6 Get the names of customers who have ordered Product A.
SELECT customers.name
FROM customers
JOIN orders ON customers.id = orders.customer_id -- joining customers to orders
JOIN order_items ON orders.order_id = order_items.order_id -- joininng orders to order_items
JOIN products ON order_items.product_id = products.product_id -- joining order_items to products
WHERE products.product_name = 'Product A'; -- filtering only product A
 
-- 10  Retrieve the average total of all orders.
SELECT AVG(total_amount) AS average_order_value
FROM orders; -- Calculating the average total amount of all orders