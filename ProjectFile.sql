create database MusicOnlineDB;
use MusicOnlineDB;
CREATE TABLE employee(
employee_id VARCHAR(50) PRIMARY KEY,
last_name CHAR(50),
first_name CHAR(50),
title VARCHAR(50),
reports_to VARCHAR(30),
levels VARCHAR(10),
birthdate TIMESTAMP,
hire_date TIMESTAMP,
address VARCHAR(120),
city VARCHAR(50),
state VARCHAR(50),
country VARCHAR(30),
postal_code VARCHAR(30),
phone VARCHAR(30),
fax VARCHAR(30),
email VARCHAR(30));

CREATE TABLE customers(
customer_id int PRIMARY KEY,
first_name CHAR(30),
last_name CHAR(30),
company VARCHAR(30),
address VARCHAR(30),
city VARCHAR(30),
state VARCHAR(30),
country VARCHAR(30),
postal_code INT8,
phone INT,
fax INT,
email VARCHAR(30),
support_rep_id VARCHAR(30));

CREATE TABLE invoice(
invoice_id VARCHAR(30) PRIMARY KEY,
customer_id VARCHAR(30),
invoice_date TIMESTAMP,
billing_address VARCHAR(120),
billing_city VARCHAR(30),
billing_state VARCHAR(30),
billing_country VARCHAR(30),
billing_postal VARCHAR(30),
total FLOAT8);

CREATE TABLE invoice_line(
invoice_line_id VARCHAR(50) PRIMARY KEY,
invoice_id VARCHAR(30),
track_id VARCHAR(30),
unit_price VARCHAR(30),
quantity VARCHAR(30));

CREATE TABLE track(
track_id VARCHAR(50) PRIMARY KEY,
name VARCHAR(30),
album_id VARCHAR(30),
media_type_id VARCHAR(30),
genre_id VARCHAR(30),
composer VARCHAR(30),
milliseconds TIMESTAMP,
bytes INT8,
unit_price INT);

CREATE TABLE playlist(
playlist_id VARCHAR(50) PRIMARY KEY,
name  VARCHAR(30));

CREATE TABLE playlist_track(
playlist_id VARCHAR(50),
track_id VARCHAR(50),
 foreign key(playlist_id) references playlist(playlist_id),
 foreign key(track_id) references track(track_id)
 );
 
 CREATE TABLE artist(
artist_id VARCHAR(50) PRIMARY KEY,
name  VARCHAR(30)); 

CREATE TABLE album(
album_id VARCHAR(50) PRIMARY KEY,
title  VARCHAR(30),
artist_id  VARCHAR(30));

CREATE TABLE media_type(
media_type_id VARCHAR(50) PRIMARY KEY,
name VARCHAR(30));

CREATE TABLE genre(
genre_id VARCHAR(50) PRIMARY KEY,
name VARCHAR(30));

select * from album;
select * from artist;
select * from customers;
select * from employee;
select * from genre;
select * from invoice;
select * from invoice_line;
select * from media_type;
select * from playlist;
select * from playlist_track;
select * from track;

select count(*) from customers;
describe customers;

#Q1 Which countries have the most Invoices?
select billing_country, count(invoice_id) as invoices
from invoice
group by billing_country
order by invoices desc limit 1;

#Q2 What are top 3 values of total invoice?
select total 
from invoice
order by total desc limit 3;

#Q3 Which city has the best customers? We would like to throw a promotional Music Festival in the city we made the most money. Write a query that returns one city that has the highest sum of invoice totals. Return both the city name & sum of all invoice totals
select billing_city, sum(total) as best_customer
from invoice
group by billing_city
order by best_customer desc limit 2;

#Q4 Who is the best customer? The customer who has spent the most money will be declared the best customer. Write a query that returns the person who has spent the most money
SELECT 
    c.Customer_id, 
    c.first_name, 
    c.last_name, 
    SUM(i.Total) AS TotalSpent
FROM Customers c
JOIN Invoice i ON c.Customer_id = i.Customer_id
GROUP BY c.Customer_id, c.first_name, c.last_name
ORDER BY TotalSpent DESC
LIMIT 1;

#Q5  Who is the senior most employee based on job title?
select first_name, last_name, title
from employee
order by levels desc limit 1;

#Q6 Write query to return the email, first name, last name, & Genre of all Rock Music listeners. Return your list ordered alphabetically by email starting with A
select distinct
    c.Email, 
    c.first_name, 
    c.last_name, 
    g.Name AS Genre
from Customers c
join Invoice i ON c.Customer_id = i.Customer_id
join invoice_line il ON i.Invoice_id = il.Invoice_id
join Track t ON il.Track_id = t.Track_id
join Genre g ON t.Genre_id = g.Genre_id
where g.Name = 'Rock'
order by c.Email ASC;

USE MusicOnlineDB;

DESCRIBE customers;