{\rtf1\ansi\ansicpg1252\cocoartf2818
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fswiss\fcharset0 Helvetica;}
{\colortbl;\red255\green255\blue255;}
{\*\expandedcolortbl;;}
\paperw11900\paperh16840\margl1440\margr1440\vieww28300\viewh17700\viewkind0
\pard\tx720\tx1440\tx2160\tx2880\tx3600\tx4320\tx5040\tx5760\tx6480\tx7200\tx7920\tx8640\pardirnatural\partightenfactor0

\f0\fs24 \cf0 -- =============================================\
\
ALTER TABLE current_data.fact_sales \
ADD CONSTRAINT fk_fact_sales_time \
FOREIGN KEY (time_id) REFERENCES history_data.dim_time(time_id);\
\
ALTER TABLE current_data.fact_sales \
ADD CONSTRAINT fk_fact_sales_product \
FOREIGN KEY (product_id) REFERENCES current_data.dim_product(product_id);\
\
ALTER TABLE current_data.fact_sales \
ADD CONSTRAINT fk_fact_sales_customer \
FOREIGN KEY (customer_id) REFERENCES current_data.dim_customer(customer_id);\
\
ALTER TABLE history_data.fact_sales_history \
ADD CONSTRAINT fk_fact_sales_history_time \
FOREIGN KEY (time_id) REFERENCES history_data.dim_time(time_id);\
\
CREATE INDEX idx_fact_sales_time_id ON current_data.fact_sales(time_id);\
CREATE INDEX idx_fact_sales_product_id ON current_data.fact_sales(product_id);\
CREATE INDEX idx_fact_sales_customer_id ON current_data.fact_sales(customer_id);\
CREATE INDEX idx_fact_sales_order_id ON current_data.fact_sales(order_id);\
\
CREATE INDEX idx_dim_time_date ON history_data.dim_time(date);\
CREATE INDEX idx_dim_product_category ON current_data.dim_product(category);\
CREATE INDEX idx_dim_customer_country ON current_data.dim_customer(country);\
CREATE INDEX idx_dim_geography_country ON history_data.dim_geography(country);\
\
CREATE INDEX idx_fact_sales_history_time ON history_data.fact_sales_history(time_id);\
\
CREATE OR REPLACE VIEW vw_sales_overview AS\
SELECT \
    dt.year,\
    dt.quarter_name,\
    dt.month_name,\
    COUNT(DISTINCT fs.order_id) as total_orders,\
    SUM(fs.quantity) as total_quantity,\
    SUM(fs.total_price) as total_sales,\
    AVG(fs.total_price) as avg_order_value,\
    COUNT(DISTINCT fs.customer_id) as unique_customers\
FROM current_data.fact_sales fs\
JOIN history_data.dim_time dt ON fs.time_id = dt.time_id\
GROUP BY dt.year, dt.quarter_name, dt.month_name;\
\
CREATE OR REPLACE VIEW vw_product_performance AS\
SELECT \
    dp.product_id,\
    dp.product_name,\
    dp.category,\
    SUM(fs.quantity) as total_quantity_sold,\
    SUM(fs.total_price) as total_revenue,\
    AVG(fs.unit_price) as avg_selling_price,\
    COUNT(DISTINCT fs.order_id) as times_ordered,\
    COUNT(DISTINCT fs.customer_id) as unique_customers\
FROM current_data.fact_sales fs\
JOIN current_data.dim_product dp ON fs.product_id = dp.product_id\
GROUP BY dp.product_id, dp.product_name, dp.category;}