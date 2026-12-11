create table customers (
  customer_id serial primary key,
  first_name varchar(50) not null,
  last_name varchar(50) not null,
  email varchar(100) not null unique,
  city varchar(50) ,
  country varchar(50),
  registration_date date
)


insert into customers (first_name, last_name, email, city, country, registration_date)
values ('John', 'Smith', 'john.smith@email.com', 'New York', 'USA', '2023-01-15'),
       ('Emma', 'Johnson', 'emma.j@email.com',' London', 'UK', '2023-02-20'),
       ('Michael', 'Brown', 'mbrown@email.com', 'Toronto', 'Canada', '2023-01-10'),
       ('Sophia', 'Davis','sophia.d@email.com', 'Sydney', 'Australia', '2023-03-05'),
       ('James', 'Wilson', 'jwilson@email.com',' New York', 'USA', '2023-02-28'),
       ('Oliver', 'Taylor', 'oliver.t@email.com', 'London', 'UK', '2023-04-12'),
       ('Ava', 'Anderson', 'ava.anderson@email.com', 'Los Angeles', 'USA', '2023-03-18'),
       ('William', 'Martinez', 'w.martinez@email.com', 'Madrid', 'Spain', '2023-01-25'),
       ('Isabella', 'Garcia', 'isabella.g@email.com', 'Mexico City', 'Mexico', '2023-02-14'),
       ('Lucas', 'Rodriguez', 'lucas.r@email.com', 'Buenos Aires', 'Argentina', '2023-03-30');


select * from customers

-- Find all distinct countries where customers are from
select distinct country 
from customers

-- Change the column name first_name to customer_first_name in the customers table
alter table customers
rename first_name to customer_first_name

-- Find all customers whose email addresses end with .com and are from either USA or UK
select * from customers
where (country = 'USA' or country='UK') and email like '%.com'


-- Display all customers with their full name in uppercase (concatenated first and last name),
-- original email, and city in lowercase.
-- Only show customers from USA or UK.
select upper(concat(customer_first_name,' ',last_name)),
  email,
  lower(city), country from customers
where country in ('USA','UK')
