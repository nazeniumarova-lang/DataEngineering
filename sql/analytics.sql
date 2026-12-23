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
-- Əlaqəli cədvəl: satış kanalları
CREATE TABLE IF NOT EXISTS sales_channels (
    channel_id SERIAL PRIMARY KEY,
    sales_channel VARCHAR(100) UNIQUE NOT NULL,
    channel_group VARCHAR(50) NOT NULL
);

-- sales cədvəlini sales_channels ilə bağlamaq (FOREIGN KEY)
ALTER TABLE sales
    ADD COLUMN IF NOT EXISTS channel_id INTEGER,
    ADD CONSTRAINT fk_sales_channel
        FOREIGN KEY (channel_id) REFERENCES sales_channels(channel_id);

-- JOIN + GROUP BY + HAVING analitik sorğusu
SELECT
    sc.channel_group,
    sc.sales_channel,
    COUNT(s.order_id) AS order_count,
    ROUND(SUM(s.total_amount), 2) AS total_revenue,
    ROUND(AVG(s.total_amount), 2) AS avg_order_value
FROM sales s
INNER JOIN sales_channels sc
    ON s.channel_id = sc.channel_id
GROUP BY
    sc.channel_group,
    sc.sales_channel
HAVING COUNT(s.order_id) >= 100
ORDER BY total_revenue DESC;