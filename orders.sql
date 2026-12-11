
create table orders (
  order_id serial primary key,
  customer_id int references customers(customer_id),
  book_id int references books(book_id),
  order_date date,
  quantity smallint,
  total_amount numeric(10,2)
)

INSERT INTO orders
(customer_id, book_id, order_date, quantity, total_amount)
VALUES
(1, 1, '2023-05-10', 2, 25.98),
(1, 6, '2023-05-15', 1, 19.99),
(2, 3, '2023-05-12', 1, 13.99),
(3, 2, '2023-05-11', 3, 44.97),
(4, 7, '2023-05-13', 1, 15.99),
(5, 9, '2023-05-14', 2, 59.98),
(2, 4, '2023-05-16', 1, 11.99),
(6, 6, '2023-05-17', 2, 39.98),
(7, 1, '2023-05-18', 1, 12.99),
(8, 8, '2023-05-19', 1, 13.99),
(1, 10, '2023-06-01', 2, 21.98),
(3, 5, '2023-06-02', 1, 12.99),
(9, 11, '2023-06-03', 3, 38.97),
(10, 12, '2023-06-04', 1, 16.99),
(4, 13, '2023-06-05', 2, 29.98),
(5, 14, '2023-06-06', 1, 13.99),
(2, 6, '2023-06-07', 1, 19.99),
(7, 3, '2023-06-08', 2, 27.98);



select * from orders


-- Count the total number of orders in the database
select count(*) from orders
select sum(quantity) from orders


  --Find the total revenue, average order amount, maximum order amount, and minimum order amount from all orders placed in June 2023.
select sum(total_amount),
      avg(total_amount),
      max(total_amount),
      min(total_amount)
from orders 
where order_date >= '2023-06-01' and order_date < '2023-07-01'

