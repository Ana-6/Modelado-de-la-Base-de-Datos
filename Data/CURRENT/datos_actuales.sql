{\rtf1\ansi\ansicpg1252\cocoartf2818
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fswiss\fcharset0 Helvetica;}
{\colortbl;\red255\green255\blue255;}
{\*\expandedcolortbl;;}
\paperw11900\paperh16840\margl1440\margr1440\vieww11520\viewh8400\viewkind0
\pard\tx720\tx1440\tx2160\tx2880\tx3600\tx4320\tx5040\tx5760\tx6480\tx7200\tx7920\tx8640\pardirnatural\partightenfactor0

\f0\fs24 \cf0 \
CREATE TABLE current_data.dim_customer (\
    customer_id SERIAL PRIMARY KEY,\
    first_name VARCHAR(100) NOT NULL,\
    last_name VARCHAR(100) NOT NULL,\
    email VARCHAR(255) NOT NULL,\
    phone VARCHAR(50),\
    city VARCHAR(100) NOT NULL,\
    country VARCHAR(100) NOT NULL,\
    source_system VARCHAR(50) NOT NULL,\
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP\
);\
\
CREATE TABLE current_data.dim_product (\
    product_id SERIAL PRIMARY KEY,\
    product_name VARCHAR(255) NOT NULL,\
    category VARCHAR(100) NOT NULL,\
    price DECIMAL(10,2) NOT NULL,\
    stock INTEGER NOT NULL,\
    source_system VARCHAR(50) NOT NULL,\
    last_updated TIMESTAMP NOT NULL,\
    is_active BOOLEAN DEFAULT TRUE,\
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP\
);\
\
CREATE TABLE current_data.fact_sales (\
    sales_id BIGSERIAL PRIMARY KEY,\
    time_id INTEGER NOT NULL,\
    product_id INTEGER NOT NULL,\
    customer_id INTEGER NOT NULL,\
    order_id INTEGER NOT NULL,\
    quantity INTEGER NOT NULL CHECK (quantity > 0),\
    unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0),\
    total_price DECIMAL(10,2) NOT NULL CHECK (total_price >= 0),\
    profit_margin DECIMAL(5,2),\
    source_system VARCHAR(50) NOT NULL,\
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP\
);}