# Library Management System – SQL Analysis

## Overview

This project demonstrates SQL analysis on a library management system using three main tables: Books, Members, and Borrow. The objective is to analyze borrowing patterns, identify active users, and understand book popularity.

## Database Structure

The project consists of the following tables:

* Books (book_id, title, author, genre)
* Members (member_id, name, city)
* Borrow (borrow_id, member_id, book_id, borrow_date)

## SQL Concepts Used

* SELECT statements
* INNER JOIN
* GROUP BY
* ORDER BY
* HAVING clause
* Aggregate functions (COUNT)

## Queries Performed

* Books borrowed by each member
* Total number of books borrowed per member
* Most popular book based on borrow count
* Members filtered by city
* Borrowing records after a specific date
* Number of readers by city
* Book popularity by genre
* Identification of active members (borrowed more than one book)

## Key Insights

* Some members borrow significantly more books than others, indicating frequent users
* Certain books are more popular and frequently borrowed
* Borrowing activity varies across users and locations
* Genre-based analysis helps understand reader preferences

## Sample Outputs

The repository includes sample query outputs demonstrating:

### Active Members (Borrowed more than 1 book)

![Active Members](output1.png)

### Books Borrowed per Member

![Books per Member](output2.png)

### Genre-wise Book Distribution

![Genre Distribution](output3.png)


## Tools Used

* SQL (SQLite Online)

## Author

Aparna Padhy
