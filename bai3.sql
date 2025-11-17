CREATE TABLE Products (
    product_id SERIAL PRIMARY KEY,
    category_id INT,
    price NUMERIC(10, 2),
    stock_quantity INT
);

INSERT INTO Products (category_id, price, stock_quantity)
SELECT 
    (RANDOM() * 100)::INT + 1, 
    (RANDOM() * 50000 + 50)::NUMERIC(10, 2),
    (RANDOM() * 100)::INT
FROM 
    generate_series(1, 100000); 

ANALYZE Products;

CREATE INDEX idx_products_category ON Products (category_id);

CLUSTER Products USING idx_products_category;

CREATE INDEX idx_products_price ON Products (price);

DROP INDEX IF EXISTS idx_products_category;
DROP INDEX IF EXISTS idx_products_price;

CREATE INDEX idx_products_category_price ON Products (category_id, price);

EXPLAIN ANALYZE 
SELECT * FROM Products WHERE category_id = 50 ORDER BY price;