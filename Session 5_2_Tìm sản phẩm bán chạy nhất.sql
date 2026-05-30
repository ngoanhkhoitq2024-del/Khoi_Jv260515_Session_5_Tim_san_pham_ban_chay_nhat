-- Bảng sản phẩm
CREATE TABLE products (
                          product_id  SERIAL PRIMARY KEY,
                          product_name VARCHAR(100) NOT NULL,
                          category VARCHAR(50)
);
-- Bảng đơn hàng
CREATE TABLE orders (
                        order_id SERIAL PRIMARY KEY,
                        product_id INT REFERENCES products (product_id),
                        quantity INT,
                        total_price DECIMAL(10, 2)
);
INSERT INTO products (product_id, product_name, category)
VALUES (1, 'Laptop Dell', 'Electronics'),
       (2, 'IPhone 15', 'Electronics'),
       (3, 'Bàn học gỗ', 'Furniture'),
       (4, 'Ghế xoay', 'Furniture');
INSERT INTO orders (order_id, product_id, quantity, total_price)
VALUES (101, 1, 2, 2200),
       (102, 2, 3, 3300),
       (103, 3, 5, 2500),
       (104, 4, 4, 1600),
       (105, 1, 1, 1100);

-- 1. Viết truy vấn con (Subquery) để tìm sản phẩm có doanh thu cao nhất trong bảng orders
-- Hiển thị: product_name, total_revenue
SELECT p.product_name, SUM(o.total_price) AS total_revenue -- revenue: doanh thu
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
HAVING SUM(o.total_price) = (SELECT (SUM(total_price))
                             FROM orders
                             GROUP BY product_id
                             ORDER BY SUM(total_price) DESC
                             LIMIT 1);

-- 2. Viết truy vấn hiển thị tổng doanh thu theo từng nhóm category (dùng JOIN + GROUP BY)
SELECT p.category, SUM(o.total_price) AS total_revenue
FROM products p -- FROM bảng nào thì bảng đó là bảng chính
JOIN orders o ON o.product_id = p.product_id
GROUP BY p.category