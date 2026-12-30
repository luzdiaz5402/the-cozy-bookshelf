-- The Cozy Bookshelf
-- My First SQL Project

CREATE TABLE books (
    book_id INTEGER PRIMARY KEY,
    title VARCHAR(200),
    author VARCHAR(100),
    genre VARCHAR(50),
    rating INTEGER,
    reading_status VARCHAR(50)
);

-- Add sample books

INSERT INTO books
(book_id, title, author, genre, rating, reading_status)

VALUES
(1, 'Book One', 'Author A', 'Romance', 5, 'Read'),
(2, 'Book Two', 'Author B', 'Fantasy', 4, 'Reading'),
(3, 'Book Three', 'Author C', 'Mystery', 5, 'Want to Read'),
(4, 'Book Four', 'Author D', 'Classics', 4, 'Read');

-- View all books

SELECT *
FROM books;

-- Find five-star books

SELECT title, author, rating
FROM books
WHERE rating = 5;

-- Find romance books

SELECT title, author
FROM books
WHERE genre = 'Romance';

-- Sort books by rating

SELECT title, rating
FROM books
ORDER BY rating DESC;
