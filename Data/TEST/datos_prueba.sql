{\rtf1\ansi\ansicpg1252\cocoartf2818
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fswiss\fcharset0 Helvetica;}
{\colortbl;\red255\green255\blue255;}
{\*\expandedcolortbl;;}
\paperw11900\paperh16840\margl1440\margr1440\vieww28300\viewh14840\viewkind0
\pard\tx720\tx1440\tx2160\tx2880\tx3600\tx4320\tx5040\tx5760\tx6480\tx7200\tx7920\tx8640\pardirnatural\partightenfactor0

\f0\fs24 \cf0 INSERT INTO history_data.dim_time (date, day, month, quarter, year, week_number, month_name, quarter_name, is_weekend)\
VALUES \
('2024-01-15', 15, 1, 1, 2024, 3, 'January', 'Q1', false),\
('2024-01-16', 16, 1, 1, 2024, 3, 'January', 'Q1', false),\
('2024-01-17', 17, 1, 1, 2024, 3, 'January', 'Q1', false);\
\
INSERT INTO current_data.dim_customer (customer_id, first_name, last_name, email, city, country, source_system)\
VALUES \
(1, 'Juan', 'P\'e9rez', 'juan@email.com', 'Madrid', 'Espa\'f1a', 'CSV'),\
(2, 'Mar\'eda', 'G\'f3mez', 'maria@email.com', 'Barcelona', 'Espa\'f1a', 'CSV'),\
(3, 'Carlos', 'L\'f3pez', 'carlos@email.com', 'Ciudad de M\'e9xico', 'M\'e9xico', 'CSV');\
\
INSERT INTO current_data.dim_product (product_id, product_name, category, price, stock, source_system, last_updated)\
VALUES \
(1, 'Laptop Gaming', 'Electr\'f3nicos', 1200.00, 50, 'CSV', NOW()),\
(2, 'Smartphone', 'Electr\'f3nicos', 800.00, 100, 'CSV', NOW()),\
(3, 'Auriculares', 'Accesorios', 150.00, 200, 'CSV', NOW());\
\
INSERT INTO current_data.fact_sales (time_id, product_id, customer_id, order_id, quantity, unit_price, total_price, source_system)\
VALUES \
(1, 1, 1, 1001, 1, 1200.00, 1200.00, 'CSV'),\
(1, 2, 1, 1001, 2, 800.00, 1600.00, 'CSV'),\
(2, 3, 2, 1002, 3, 150.00, 450.00, 'CSV'),\
(3, 1, 3, 1003, 1, 1200.00, 1200.00, 'CSV'),\
(3, 2, 3, 1003, 1, 800.00, 800.00, 'CSV');\
\
SELECT SUM(total_price) as total_ventas_global\
FROM current_data.fact_sales;}