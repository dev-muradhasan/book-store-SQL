
create table books (
  book_id serial primary key,
  title varchar(200) not null,
  author varchar(100) not null,
  genre varchar(50) not null,
  price numeric(10, 2),
  publication_year int,
  stock_quantity int
)

INSERT INTO books
(title, author, genre, price, publication_year, stock_quantity)
VALUES
('The Great Gatsby', 'F. Scott Fitzgerald', 'Fiction', 12.99, 1925, 45),
('To Kill a Mockingbird', 'Harper Lee', 'Fiction', 14.99, 1960, 32),
('1984', 'George Orwell', 'Science Fiction', 13.99, 1949, 28),
('Pride and Prejudice', 'Jane Austen', 'Romance', 11.99, 1813, 50),
('The Catcher in the Rye', 'J.D. Salinger', 'Fiction', 12.99, 1951, 22),
('Harry Potter and the Sorcerer Stone', 'J.K. Rowling', 'Fantasy', 19.99, 1997, 60),
('The Hobbit', 'J.R.R. Tolkien', 'Fantasy', 15.99, 1937, 38),
('Brave New World', 'Aldous Huxley', 'Science Fiction', 13.99, 1932, 25),
('The Lord of the Rings', 'J.R.R. Tolkien', 'Fantasy', 29.99, 1954, 41),
('Animal Farm', 'George Orwell', 'Fiction', 10.99, 1945, 55),
('Fahrenheit 451', 'Ray Bradbury', 'Science Fiction', 12.99, 1953, 30),
('The Great Adventure', 'John Anderson', 'Fiction', 16.99, 2020, 18),
('Mystery in Paris', 'Marie Dubois', 'Mystery', 14.99, 2019, 27),
('Romance in Rome', 'Isabella Rossi', 'Romance', 13.99, 2021, 35);


select * from books


-- Display all books with their titles and prices, ordered by price (lowest to highest)
-- Find all books whose titles start with "The"
select * from books
where title like 'The%'

select * from books
where title ilike 'THE%'

select * from books
order by price desc

select * from books
order by price asc



-- Find all books in the Fantasy genre
select * from books
where genre = 'Fantasy'


-- ind the average price of books by genre, but only show genres with an average price greater than $14
select genre, round(avg(price), 2) as average_price
from books
group by genre
having avg(price)>14

