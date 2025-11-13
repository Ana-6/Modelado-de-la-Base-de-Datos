{\rtf1\ansi\ansicpg1252\cocoartf2818
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fswiss\fcharset0 Helvetica;}
{\colortbl;\red255\green255\blue255;}
{\*\expandedcolortbl;;}
\paperw11900\paperh16840\margl1440\margr1440\vieww28300\viewh17700\viewkind0
\pard\tx720\tx1440\tx2160\tx2880\tx3600\tx4320\tx5040\tx5760\tx6480\tx7200\tx7920\tx8640\pardirnatural\partightenfactor0

\f0\fs24 \cf0 \
CREATE TABLE history_data.dim_time (\
    time_id SERIAL PRIMARY KEY,\
    date DATE NOT NULL UNIQUE,\
    day SMALLINT NOT NULL,\
    month SMALLINT NOT NULL,\
    quarter SMALLINT NOT NULL,\
    year SMALLINT NOT NULL,\
    week_number SMALLINT NOT NULL,\
    month_name VARCHAR(20) NOT NULL,\
    quarter_name VARCHAR(10) NOT NULL,\
    is_weekend BOOLEAN NOT NULL,\
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP\
);\
\
CREATE TABLE history_data.dim_geography (\
    geography_id SERIAL PRIMARY KEY,\
    city VARCHAR(100) NOT NULL,\
    country VARCHAR(100) NOT NULL,\
    region VARCHAR(100),\
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP\
);\
\
CREATE TABLE history_data.fact_sales_history (\
    sales_id BIGINT PRIMARY KEY,\
    time_id INTEGER NOT NULL,\
    product_id INTEGER NOT NULL,\
    customer_id INTEGER NOT NULL,\
    order_id INTEGER NOT NULL,\
    quantity INTEGER NOT NULL,\
    unit_price DECIMAL(10,2) NOT NULL,\
    total_price DECIMAL(10,2) NOT NULL,\
    profit_margin DECIMAL(5,2),\
    source_system VARCHAR(50) NOT NULL,\
    created_date TIMESTAMP,\
    archive_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP\
);\
\
CREATE OR REPLACE FUNCTION populate_dim_time(\
    start_date DATE DEFAULT '2020-01-01',\
    end_date DATE DEFAULT '2025-12-31'\
) \
RETURNS VOID AS $$\
DECLARE\
    current_date DATE := start_date;\
BEGIN\
    WHILE current_date <= end_date LOOP\
        INSERT INTO history_data.dim_time (\
            date, day, month, quarter, year, \
            week_number, month_name, quarter_name, is_weekend\
        )\
        VALUES (\
            current_date,\
            EXTRACT(DAY FROM current_date),\
            EXTRACT(MONTH FROM current_date),\
            EXTRACT(QUARTER FROM current_date),\
            EXTRACT(YEAR FROM current_date),\
            EXTRACT(WEEK FROM current_date),\
            TO_CHAR(current_date, 'Month'),\
            'Q' || EXTRACT(QUARTER FROM current_date),\
            EXTRACT(DOW FROM current_date) IN (0, 6)\
        );\
        \
        current_date := current_date + INTERVAL '1 day';\
    END LOOP;\
END;\
$$ LANGUAGE plpgsql;}