CREATE DATABASE BookStoreDb

USE BookStoreDb

CREATE TABLE Users(
Id INT PRIMARY KEY IDENTITY,
Title VARCHAR(100) NOT NULL,
Author VARCHAR(50)NOT NULL,
Price INT NOT NULL CHECK(Price>0 AND Price<201)DEFAULT 0,
PageCount INT NOT NULL CHECK (PageCount>0)DEFAULT 0,
Genre VARCHAR(20) NOT NULL DEFAULT 'Drama',
ReleaseYear INT NOT NULL
)


ALTER Table Users Add BookLanguage VARCHAR

Drop Table Users

INSERT INTO Users VALUES
('Harry Potter', 'J.K. Rowling', 25, 350, 'Fantasy', 2001),
('The Hobbit', 'J.R.R. Tolkien', 30, 400, 'Fantasy', 1937),
('Love and Pride', 'Theodore Edward Hook', 15, 200, 'Romance', 1970),
('Inferno', 'Dan Brown', 20, 450, 'Thriller', 2013),
('The Alchemist', 'Paulo Coelho', 18, 250, 'Dram', 1988),
('Horror Night', 'A. King', 12, 120, 'Horror', 2005)

DELETE from Users WHERE Id=3

UPDATE Users SET Price=55 WHERE Id=2


SELECT * from  Users

SELECT Title,Author from  Users


SELECT * from  Users WHERE Price>20
SELECT * from  Users WHERE Genre='Fantasy'
SELECT * from  Users WHERE ReleaseYear<2010
SELECT * from  Users WHERE Price BETWEEN 10 AND 30
SELECT * from  Users WHERE Price>15 AND PageCount<100
SELECT * from  Users WHERE Author LIKE 'A%'
SELECT * from  Users WHERE Title LIKE '%Love%'
SELECT * from  Users WHERE Genre IN ('Fantasy', 'Horror')
SELECT * from  Users WHERE ReleaseYear > 2000 AND PageCount > 300
SELECT * from  Users WHERE Price IN (10, 20, 30)
SELECT * from  Users ORDER BY Price ASC
SELECT * from  Users ORDER BY PageCount DESC
SELECT MAX(Price) from Users
SELECT MIN(PageCount) from Users
SELECT COUNT (*) from Users
SELECT AVG (Price) from Users










