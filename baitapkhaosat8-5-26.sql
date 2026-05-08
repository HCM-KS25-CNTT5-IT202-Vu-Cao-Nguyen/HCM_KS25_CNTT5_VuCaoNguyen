CREATE DATABASE IF NOT EXISTS BookStore_db;
USE BookStore_db;

DROP TABLE IF EXISTS BookOrder;
DROP TABLE IF EXISTS Book;
DROP TABLE IF EXISTS Category;

CREATE TABLE Category (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE Book (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    status INT DEFAULT 1,
    publish_date DATE,
    price DECIMAL(14,0),
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Category(category_id) ON DELETE CASCADE
);

CREATE TABLE BookOrder (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    book_id INT NOT NULL,
    order_date DATE DEFAULT (CURRENT_DATE),
    delivery_date DATE
);

ALTER TABLE BookOrder
ADD CONSTRAINT fk_dd CHECK (delivery_date >= order_date);

ALTER TABLE Book
ADD COLUMN author_name VARCHAR(100) NOT NULL;

ALTER TABLE BookOrder 
MODIFY customer_name VARCHAR(200);

INSERT INTO Category (category_name, description) 
VALUES 
    ('IT & Tech', 'Sách lập trình'),
    ('Business', 'Sách kinh doanh'),
    ('Novel', 'Tiểu thuyết');

INSERT INTO Book (title, status, publish_date, price, category_id, author_name)
VALUES 
    ('Clean Code', 1, '2020-05-10', 500000, 1, 'Robert C. Martin'),
    ('Đắc Nhân Tâm', 0, '2018-08-20', 150000, 2, 'Dale Carnegie'),
    ('JavaScript Nâng cao', 1, '2023-01-15', 350000, 1, 'Kyle Simpson'),
    ('Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');

INSERT INTO BookOrder (order_id, customer_name, book_id, order_date, delivery_date) 
VALUES 
    (101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
    (102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
    (103, 'Le Hoang Yen', 4, '2025-03-12', NULL);

UPDATE Book 
SET price = price + 50000 
WHERE category_id = 1;

UPDATE BookOrder
SET delivery_date = '2025-12-31' 
WHERE delivery_date IS NULL;

DELETE FROM BookOrder 
WHERE order_date < '2025-02-01';

SELECT title, author_name, 
    CASE 
        WHEN status = 1 THEN 'Còn Hàng nha'
        ELSE 'Hết hàng mất rồi' 
    END AS status_name
FROM Book;

SELECT * FROM Book 
ORDER BY price DESC
LIMIT 2;

SELECT category_id, COUNT(*) AS book_count 
FROM Book 
GROUP BY category_id 
HAVING COUNT(*) >= 2;

SELECT title, price
FROM Book 
WHERE price > (SELECT AVG(price) FROM Book);

SELECT * FROM Book 
WHERE book_id IN (SELECT book_id FROM BookOrder);