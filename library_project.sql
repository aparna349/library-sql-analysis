-- 📚 Library Management System – SQL Project

-- ======================
-- 1. CREATE TABLES
-- ======================

CREATE TABLE Books (
    book_id INTEGER,
    title TEXT,
    author TEXT,
    genre TEXT
);

CREATE TABLE Members (
    member_id INTEGER,
    name TEXT,
    city TEXT
);

CREATE TABLE Borrow (
    borrow_id INTEGER,
    member_id INTEGER,
    book_id INTEGER,
    borrow_date TEXT
);

-- ======================
-- 2. INSERT DATA
-- ======================

INSERT INTO Books VALUES
(1, 'Harry Potter', 'J.K. Rowling', 'Fantasy'),
(2, 'The Alchemist', 'Paulo Coelho', 'Fiction'),
(3, 'Atomic Habits', 'James Clear', 'Self-help'),
(4, 'Ikigai', 'Hector Garcia', 'Philosophy');

INSERT INTO Members VALUES
(1, 'Amit', 'Mumbai'),
(2, 'Sara', 'Delhi'),
(3, 'Rohan', 'Pune');

INSERT INTO Borrow VALUES
(1, 1, 2, '2024-01-10'),
(2, 2, 1, '2024-01-12'),
(3, 1, 3, '2024-02-01'),
(4, 3, 4, '2024-02-05');

-- ======================
-- 3. SQL QUERIES
-- ======================

-- 1. Who borrowed which book
SELECT Members.name, Books.title
FROM Borrow
JOIN Members ON Borrow.member_id = Members.member_id
JOIN Books ON Borrow.book_id = Books.book_id;

-- 2. Total books per member
SELECT Members.name, COUNT(*) AS total_books
FROM Borrow
JOIN Members ON Borrow.member_id = Members.member_id
GROUP BY Members.name;

-- 3. Most popular book
SELECT Books.title, COUNT(*) AS times_borrowed
FROM Borrow
JOIN Books ON Borrow.book_id = Books.book_id
GROUP BY Books.title
ORDER BY times_borrowed DESC
LIMIT 1;

-- 4. Members from Mumbai
SELECT * FROM Members
WHERE city = 'Mumbai';

-- 5. Recent borrowings
SELECT * FROM Borrow
WHERE borrow_date > '2024-01-15';

-- 6. Top city with most readers
SELECT city, COUNT(*) AS readers
FROM Members
GROUP BY city
ORDER BY readers DESC;

-- 7. Books borrowed by genre
SELECT Books.genre, COUNT(*) AS total
FROM Borrow
JOIN Books ON Borrow.book_id = Books.book_id
GROUP BY Books.genre;

-- 8. Members who borrowed more than 1 book
SELECT Members.name, COUNT(*) AS total_books
FROM Borrow
JOIN Members ON Borrow.member_id = Members.member_id
GROUP BY Members.name
HAVING total_books > 1;