-- PostgreSQL cədvəlinin yaradılması
CREATE TABLE IF NOT EXISTS sales (
    order_id BIGINT PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id INTEGER NOT NULL,
    product_id VARCHAR(10) NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(60) NOT NULL,
    city VARCHAR(60) NOT NULL,
    sales_channel VARCHAR(40) NOT NULL,
    payment_method VARCHAR(40) NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price > 0),
    discount_rate NUMERIC(5,2) NOT NULL CHECK (discount_rate >= 0 AND discount_rate <= 1),
    total_amount NUMERIC(14,2) NOT NULL CHECK (total_amount >= 0)
);

-- CSV faylını PostgreSQL-ə yükləmək üçün psql nümunəsi:
-- \copy sales FROM 'data/sales_dataset_clean.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

-- 1. Kateqoriyalar üzrə ümumi gəlir
SELECT category, ROUND(SUM(total_amount), 2) AS revenue
FROM sales
GROUP BY category
ORDER BY revenue DESC;

-- 2. Şəhərlər üzrə sifariş sayı və gəlir
SELECT city, COUNT(*) AS order_count, ROUND(SUM(total_amount), 2) AS revenue
FROM sales
GROUP BY city
HAVING COUNT(*) >= 100
ORDER BY revenue DESC;

-- 3. Aylıq satış dinamikası
SELECT DATE_TRUNC('month', order_date)::date AS month,
       COUNT(*) AS orders,
       ROUND(SUM(total_amount), 2) AS revenue
FROM sales
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY month;

-- Əlavə: satış kanalları üzrə orta sifariş məbləği
SELECT sales_channel, ROUND(AVG(total_amount), 2) AS avg_order_value
FROM sales
GROUP BY sales_channel
ORDER BY avg_order_value DESC;
