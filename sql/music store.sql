
CREATE DATABASE music_store;
USE music_store;
CREATE TABLE Genre (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(120)
);

CREATE TABLE MediaType (
    media_type_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(120)
);

CREATE TABLE Employee (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    last_name VARCHAR(120),
    first_name VARCHAR(120),
    title VARCHAR(120),
    reports_to INT,
    levels VARCHAR(255),
    birthdate DATE,
    hire_date DATE,
    address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100),
    postal_code VARCHAR(20),
    phone VARCHAR(50),
    fax VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE Customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(120),
    last_name VARCHAR(120),
    company VARCHAR(120),
    address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100),
    postal_code VARCHAR(20),
    phone VARCHAR(50),
    fax VARCHAR(50),
    email VARCHAR(100),
    support_rep_id INT,
    FOREIGN KEY (support_rep_id)
        REFERENCES Employee(employee_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Artist (
    artist_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(120)
);

CREATE TABLE Album (
    album_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(160),
    artist_id INT,
    FOREIGN KEY (artist_id)
        REFERENCES Artist(artist_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Track (
    track_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200),
    album_id INT,
    media_type_id INT,
    genre_id INT,
    composer VARCHAR(220),
    milliseconds INT,
    bytes INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (album_id)
        REFERENCES Album(album_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (media_type_id)
        REFERENCES MediaType(media_type_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (genre_id)
        REFERENCES Genre(genre_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Invoice (
    invoice_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    invoice_date DATE,
    billing_address VARCHAR(255),
    billing_city VARCHAR(100),
    billing_state VARCHAR(100),
    billing_country VARCHAR(100),
    billing_postal_code VARCHAR(20),
    total DECIMAL(10,2),
    FOREIGN KEY (customer_id)
        REFERENCES Customer(customer_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE InvoiceLine (
    invoice_line_id INT AUTO_INCREMENT PRIMARY KEY,
    invoice_id INT,
    track_id INT,
    unit_price DECIMAL(10,2),
    quantity INT,
    FOREIGN KEY (invoice_id)
        REFERENCES Invoice(invoice_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (track_id)
        REFERENCES Track(track_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Playlist (
    playlist_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255)
);

CREATE TABLE PlaylistTrack (
    playlist_id INT,
    track_id INT,
    PRIMARY KEY (playlist_id, track_id),
    FOREIGN KEY (playlist_id)
        REFERENCES Playlist(playlist_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (track_id)
        REFERENCES Track(track_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
SHOW TABLES;
SELECT * FROM Genre;
SELECT * FROM employee;
SELECT * FROM customer;
 select * from MediaType;
 SELECT * FROM mediatype;
 SELECT * FROM artist;
 SELECT * FROM album;
 SELECT * FROM invoice;
 SELECT * FROM track;
 SELECT count(*) FROM invoiceline;
 SELECT * FROM playlist;
 SELECT * FROM playlisttrack;
 SHOW VARIABLES LIKE 'secure_file_priv';
 use music_store;
 LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/track.csv'
INTO TABLE Track
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(track_id,
 name,
 album_id,
 media_type_id,
 genre_id,
 composer,
 milliseconds,
 bytes,
 unit_price);
 SELECT COUNT(*) FROM Track;
 SELECT 'Genre' AS Table_Name, COUNT(*) AS Records FROM Genre
UNION ALL
SELECT 'MediaType', COUNT(*) FROM MediaType
UNION ALL
SELECT 'Employee', COUNT(*) FROM Employee
UNION ALL
SELECT 'Customer', COUNT(*) FROM Customer
UNION ALL
SELECT 'Artist', COUNT(*) FROM Artist
UNION ALL
SELECT 'Album', COUNT(*) FROM Album
UNION ALL
SELECT 'Track', COUNT(*) FROM Track
UNION ALL
SELECT 'Invoice', COUNT(*) FROM Invoice
UNION ALL
SELECT 'InvoiceLine', COUNT(*) FROM InvoiceLine
UNION ALL
SELECT 'Playlist', COUNT(*) FROM Playlist
UNION ALL
SELECT 'PlaylistTrack', COUNT(*) FROM PlaylistTrack;

SELECT *
FROM Employee
ORDER BY levels DESC
LIMIT 1;

SELECT billing_country,
COUNT(*) AS total_invoices
FROM Invoice
GROUP BY billing_country
ORDER BY total_invoices DESC;

SELECT billing_country,
COUNT(*) AS total_invoices
FROM Invoice
GROUP BY billing_country
ORDER BY total_invoices DESC;

SELECT total
FROM Invoice
ORDER BY total DESC
LIMIT 3;

SELECT billing_city,
SUM(total) AS total_revenue
FROM Invoice
GROUP BY billing_city
ORDER BY total_revenue DESC
LIMIT 1;


SELECT DISTINCT
c.email,
c.first_name,
c.last_name,
g.name AS genre
FROM Customer c
JOIN Invoice i
ON c.customer_id = i.customer_id
JOIN InvoiceLine il
ON i.invoice_id = il.invoice_id
JOIN Track t
ON il.track_id = t.track_id
JOIN Genre g
ON t.genre_id = g.genre_id
WHERE g.name = 'Rock'
ORDER BY c.email;

SELECT
a.name AS artist_name,
COUNT(t.track_id) AS total_tracks
FROM Artist a
JOIN Album al
ON a.artist_id = al.artist_id
JOIN Track t
ON al.album_id = t.album_id
JOIN Genre g
ON t.genre_id = g.genre_id
WHERE g.name = 'Rock'
GROUP BY a.artist_id, a.name
ORDER BY total_tracks DESC
LIMIT 10;

SELECT
name,
milliseconds
FROM Track
WHERE milliseconds >
(
SELECT AVG(milliseconds)
FROM Track
)
ORDER BY milliseconds DESC;

SELECT
c.first_name,
c.last_name,
a.name AS artist_name,
SUM(il.unit_price * il.quantity) AS total_spent
FROM Customer c
JOIN Invoice i
ON c.customer_id = i.customer_id
JOIN InvoiceLine il
ON i.invoice_id = il.invoice_id
JOIN Track t
ON il.track_id = t.track_id
JOIN Album al
ON t.album_id = al.album_id
JOIN Artist a
ON al.artist_id = a.artist_id
GROUP BY
c.customer_id,
a.artist_id,
c.first_name,
c.last_name,
a.name
ORDER BY total_spent DESC;

WITH genre_sales AS
(
SELECT
i.billing_country,
g.name AS genre,
COUNT(il.quantity) AS purchases,
RANK() OVER
(
PARTITION BY i.billing_country
ORDER BY COUNT(il.quantity) DESC
) AS rnk
FROM Invoice i
JOIN InvoiceLine il
ON i.invoice_id = il.invoice_id
JOIN Track t
ON il.track_id = t.track_id
JOIN Genre g
ON t.genre_id = g.genre_id
GROUP BY
i.billing_country,
g.name
)

SELECT
billing_country,
genre,
purchases
FROM genre_sales
WHERE rnk = 1;

WITH customer_spending AS
(
SELECT
i.billing_country,
c.customer_id,
c.first_name,
c.last_name,
SUM(i.total) AS total_spent,
RANK() OVER
(
PARTITION BY i.billing_country
ORDER BY SUM(i.total) DESC
) AS rnk
FROM Customer c
JOIN Invoice i
ON c.customer_id = i.customer_id
GROUP BY
i.billing_country,
c.customer_id,
c.first_name,
c.last_name
)

SELECT
billing_country,
customer_id,
first_name,
last_name,
total_spent
FROM customer_spending
WHERE rnk = 1;
desc track;
