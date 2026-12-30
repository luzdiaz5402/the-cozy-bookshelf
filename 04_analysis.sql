-- The Cozy Bookshelf
-- SQL Data Analysis
-- Created by Luz Diaz-Tejada

-- Count total books

SELECT COUNT(*) AS total_books
FROM books;

-- Calculate average rating

SELECT ROUND(AVG(rating), 2) AS average_rating
FROM books;

-- Count books by genre

SELECT
    genre,
    COUNT(*) AS total_books
FROM books
GROUP BY genre
ORDER BY total_books DESC;

-- Analyze average ratings by genre

SELECT
    genre,
    COUNT(*) AS rated_books,
    ROUND(AVG(rating), 2) AS average_rating
FROM books
WHERE rating IS NOT NULL
GROUP BY genre
ORDER BY average_rating DESC;

-- Calculate reading progress percentage

SELECT
    COUNT(*) AS total_books,
    COUNT(CASE WHEN reading_status = 'Read' THEN 1 END) AS books_read,
    ROUND(
        COUNT(CASE WHEN reading_status = 'Read' THEN 1 END)
        * 100.0 / COUNT(*),
        2
    ) AS reading_progress_percentage
FROM books;
